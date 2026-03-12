import 'package:get/get.dart';

class LocationController extends GetxController {
  var lat = "".obs;
  var lon = "".obs;
  var street = "".obs;
  var subLocality = "".obs;
  var locality = "".obs;
  var subAdministrativeArea = "".obs;
  var administrativeArea = "".obs;
  var postalCode = "".obs;
  var country = "".obs;

  void currentLocation(
    String lat,
    String lon,
    String street,
    String subLocality,
    String locality,
    String subAdministrativeArea,
    String administrativeArea,
    String postalCode,
    String country,
  ) {
    this.lat.value = lat;
    this.lon.value = lon;
    this.street.value = street;
    this.subLocality.value = subLocality;
    this.locality.value = locality;
    this.subAdministrativeArea.value = subAdministrativeArea;
    this.administrativeArea.value = administrativeArea;
    this.postalCode.value = postalCode;
    this.country.value = country;
  }
}
