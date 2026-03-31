class ValueValidator {
  static bool isValidValue(String? value) {
    if (value == null || value.isEmpty) return false;
    if (value == "0" || value == "0.00") return false;
    if (value == "0000-00-00" || value == "0000-00-00 00:00:00") return false;
    if (value.toLowerCase() == "null") return false;
    return true;
  }

  static bool isValidDate(String? dateString) {
    if (!isValidValue(dateString)) return false;
    try {
      DateTime parsedDate = DateTime.parse(dateString!);
      return parsedDate.year > 2000;
    } catch (e) {
      return false;
    }
  }

  static bool isValidDailyRecord(String? record) {
    if (!isValidValue(record)) return false;
    return record!.contains('http') || record.contains('.pdf') || record.contains('/');
  }

  static bool isValidUrl(String? url) {
    if (!isValidValue(url)) return false;
    return url!.startsWith('http') || url.startsWith('https');
  }
}