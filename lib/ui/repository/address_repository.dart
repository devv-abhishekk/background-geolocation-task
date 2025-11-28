import 'package:geocoding/geocoding.dart';
import 'package:task/data/models/selected_address_model.dart';

class AddressRepository {
  Future<SelectedAddressModel?> getAddressFromLatLng(
    double lat,
    double lng,
  ) async {
    try {
      final List<Placemark> placeMarks = await placemarkFromCoordinates(
        lat,
        lng,
      );
      if (placeMarks.isNotEmpty) {
        final Placemark placemark = placeMarks[0];
        var selectedObj = SelectedAddressModel(
          completeAddress:
              "${placemark.locality}, ${placemark.administrativeArea}",
          completeAddress1:
              "${placemark.name}, ${placemark.locality}, ${placemark.administrativeArea}, ${placemark.postalCode}",
          street: placemark.street,
          name: placemark.subLocality,
          city: placemark.locality,
          pinCode: placemark.postalCode,
          locality: placemark.locality,
          lat: lat,
          lng: lng,
        );
        return selectedObj;
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
