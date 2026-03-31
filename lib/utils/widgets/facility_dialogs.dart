import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData;
import 'package:petzon/services/date_helper.dart';
import 'package:petzon/services/facility_validator.dart';
import 'package:petzon/utils/download/downloadfile.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/vetpms/model/get/consultation_detailed.dart';
import 'package:url_launcher/url_launcher.dart';

class RecordsDialog extends StatelessWidget {
  final List<Map<String, String>> records;
  final VoidCallback onClose;

  const RecordsDialog({
    Key? key,
    required this.records,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PdfDownloadController>();

    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: Text(
        "Medical Records",
        style: AppFontStyle.largetextstyle(context, AppColors.primaryColor),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5,
          ),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              final recordIndex = -3 - index;
              return _RecordItem(
                record: record,
                recordIndex: recordIndex,
                controller: controller,
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: onClose,
          child: Text(
            "Close",
            style: TextStyle(color: AppColors.secondaryColor),
          ),
        ),
      ],
    );
  }
}

class _RecordItem extends StatelessWidget {
  final Map<String, String> record;
  final int recordIndex;
  final PdfDownloadController controller;

  const _RecordItem({
    required this.record,
    required this.recordIndex,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        _getRecordIcon(record['type']!),
        color: AppColors.primaryColor,
        size: 24,
      ),
      title: Text(
        record['name']!,
        style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
      ),
     
      trailing: Obx(() {
        if (controller.downloadingIndex.value == recordIndex) {
          return _RecordProgressIndicator(controller: controller);
        }
        return IconButton(
          icon: Icon(
            Icons.download,
            color: AppColors.primaryColor,
          ),
          onPressed: () => _handleDownload(context),
          tooltip: "Download ${record['name']}",
        );
      }),
      onTap: () => _handleDownload(context),
    );
  }

  IconData _getRecordIcon(String recordType) {
    switch (recordType) {
      case 'lab_report':
        return Icons.science;
      case 'prescription':
        return Icons.medical_services;
      case 'case_summary':
        return Icons.description;
      default:
        return Icons.file_download;
    }
  }

  void _handleDownload(BuildContext context) {
    controller.downloadPdf(
      record['link']!,
      "${record['type']}_${DateTime.now().millisecondsSinceEpoch}",
      recordIndex,
    );
    controller.downloadingIndex.listen((value) {
      if (value == recordIndex && context.mounted) {
        Navigator.pop(context);
      }
    });
  }
}

class _RecordProgressIndicator extends StatelessWidget {
  final PdfDownloadController controller;

  const _RecordProgressIndicator({
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LinearProgressIndicator(
            value: controller.progress.value / 100,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${controller.progress.value.toStringAsFixed(0)}%",
                style: const TextStyle(fontSize: 10),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 16),
                onPressed: controller.cancelDownload,
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }
}



class ConsultationDialog extends StatelessWidget {
  final ConsultationDetailData data;
  final VoidCallback onClose;

  const ConsultationDialog({
    Key? key,
    required this.data,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      titlePadding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.9,
        minWidth: MediaQuery.of(context).size.width * 0.85,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: Text(
        data.patientName,
        style: AppFontStyle.xxlargetextstyle(context, AppColors.primaryColor),
      ),
      content: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _DialogSection(
              title: "Patient Information",
              children: [
                _InfoRow(title: "Encounter ID", value: data.encounterId),
                _InfoRow(title: "Appointment ID", value: data.appointmentId),
                _InfoRow(title: "Patient ID", value: data.patientId),
                _InfoRow(title: "Medical Record No", value: data.medicalRecordNo),
              ],
            ),
            _DialogSection(
              title: "Doctor Information",
              children: [
                _InfoRow(title: "Doctor Name", value: data.vetName),
              ],
            ),
            _DialogSection(
              title: "Appointment Details",
              children: [
                _DateRow(title: "Date", dateString: data.date),
                _InfoRow(title: "Day", value: data.day),
                _InfoRow(title: "Type", value: data.type),
              ],
            ),
            _DialogSection(
              title: "Medical Records",
              children: [
                _InfoRow(title: "Medical Record No", value: data.medicalRecordNo),
              ],
            ),
            if (data.invoiceStatus != "0")
              _DialogSection(
                title: "Invoice Information",
                children: [
                  _InfoRow(title: "Invoice Status", value: data.invoiceStatus),
                  _InfoRow(title: "Invoice Number", value: data.invoiceNumber),
                  _DateRow(title: "Invoice Date", dateString: data.invoiceDate),
                  _InfoRow(title: "Payment Status", value: data.paymentStatus),
                ],
              ),
            if (ValueValidator.isValidDate(data.dischargeDate))
              _DateRow(title: "Discharge Date", dateString: data.dischargeDate),
            if (ValueValidator.isValidDailyRecord(data.dailyPatientRecord))
              _DailyRecordButton(recordUrl: data.dailyPatientRecord!),
            if (ValueValidator.isValidUrl(data.invoiceLink))
              _InvoiceLinkButton(invoiceUrl: data.invoiceLink!),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: onClose,
          child: Text(
            "Close",
            style: TextStyle(color: AppColors.secondaryColor),
          ),
        ),
      ],
    );
  }
}

class _DialogSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DialogSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(
            title,
            style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor).copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        ...children,
        SizedBox(height: AppPadding.ten(context)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String? value;

  const _InfoRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    if (!ValueValidator.isValidValue(value)) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
            ),
            TextSpan(
              text: value!,
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  final String title;
  final String? dateString;

  const _DateRow({
    required this.title,
    required this.dateString,
  });

  @override
  Widget build(BuildContext context) {
    if (!ValueValidator.isValidDate(dateString)) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
            ),
            TextSpan(
              text: DateHelper.formatDateTime(dateString!),
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyRecordButton extends StatelessWidget {
  final String recordUrl;

  const _DailyRecordButton({
    required this.recordUrl,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PdfDownloadController>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Obx(() {
        if (controller.downloadingIndex.value == -2) {
          return _ProgressIndicator(controller: controller);
        }
        return ElevatedButton.icon(
          onPressed: () => _handleDownload(context, controller, recordUrl, "daily_record", -2),
          icon: const Icon(Icons.download, size: 18),
          label: Text(
            "Download Daily Record",
            style: AppFontStyle.smalltextstyle(context, Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }),
    );
  }

  void _handleDownload(
    BuildContext context,
    PdfDownloadController controller,
    String url,
    String fileName,
    int index,
  ) {
    controller.downloadPdf(url, fileName, index);
    controller.downloadingIndex.listen((value) {
      if (value == index && context.mounted) {
        Navigator.pop(context);
      }
    });
  }
}

class _InvoiceLinkButton extends StatelessWidget {
  final String invoiceUrl;

  const _InvoiceLinkButton({
    required this.invoiceUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton.icon(
        onPressed: () async {
          final uri = Uri.parse(invoiceUrl);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Could not open invoice link")),
            );
          }
        },
        icon: const Icon(Icons.receipt, size: 18),
        label: Text(
          "View Invoice",
          style: AppFontStyle.smalltextstyle(context, Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}

class _ProgressIndicator extends StatelessWidget {
  final PdfDownloadController controller;

  const _ProgressIndicator({
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LinearProgressIndicator(
          value: controller.progress.value / 100,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${controller.progress.value.toStringAsFixed(0)}%",
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.close, size: 16),
              onPressed: controller.cancelDownload,
              constraints: const BoxConstraints(),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
      ],
    );
  }
}







class FormsDialog extends StatelessWidget {
  final List<FormData> forms;
  final VoidCallback onClose;

  const FormsDialog({
    Key? key,
    required this.forms,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PdfDownloadController>();

    return AlertDialog(
      backgroundColor: AppColors.whiteColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: Text(
        "Forms",
        style: AppFontStyle.largetextstyle(context, AppColors.primaryColor),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5,
          ),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: forms.length,
            itemBuilder: (context, index) {
              final form = forms[index];
              return _FormItem(
                form: form,
                index: index,
                controller: controller,
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: onClose,
          child: Text(
            "Close",
            style: TextStyle(color: AppColors.secondaryColor),
          ),
        ),
      ],
    );
  }
}

class _FormItem extends StatelessWidget {
  final FormData form;
  final int index;
  final PdfDownloadController controller;

  const _FormItem({
    required this.form,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          Icons.description,
          color: AppColors.primaryColor,
          size: 24,
        ),
        title: Text(
          form.formName,
          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          "Click to download",
          style: AppFontStyle.xsmalltextstyle(context, AppColors.greyColor),
        ),
        trailing: Obx(() {
          if (controller.downloadingIndex.value == index) {
            return _FormProgressIndicator(controller: controller);
          }
          return IconButton(
            icon: Icon(
              Icons.download,
              color: AppColors.primaryColor,
            ),
            onPressed: () => _handleDownload(context),
            tooltip: "Download ${form.formName}",
          );
        }),
        onTap: () => _handleDownload(context),
      ),
    );
  }

  void _handleDownload(BuildContext context) {
    controller.downloadPdf(form.formLink, form.formName, index);
    controller.downloadingIndex.listen((value) {
      if (value == index && context.mounted) {
        Navigator.pop(context);
      }
    });
  }
}

class _FormProgressIndicator extends StatelessWidget {
  final PdfDownloadController controller;

  const _FormProgressIndicator({
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LinearProgressIndicator(
            value: controller.progress.value / 100,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${controller.progress.value.toStringAsFixed(0)}%",
                style: const TextStyle(fontSize: 10),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 16),
                onPressed: controller.cancelDownload,
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }
}





