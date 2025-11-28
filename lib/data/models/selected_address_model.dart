class SelectedAddressModel {
  String? addressId;
  String? street;
  String? city;
  String? cityId;
  String? stateId;
  String? name;
  String? fullName;
  String? locality;
  String? completeAddress;
  String? completeAddress1;
  String? pinCode;
  double? lat;
  double? lng;
  bool? isEditAddress;
  String? altPhoneNumber;
  String? landmark;
  String? instruction;

  SelectedAddressModel({
    this.street,
    this.addressId,
    this.city,
    this.cityId,
    this.stateId,
    this.fullName,
    this.name,
    this.locality,
    this.completeAddress,
    this.completeAddress1,
    this.pinCode,
    this.lat,
    this.isEditAddress,
    this.lng,
    this.altPhoneNumber,
    this.landmark,
    this.instruction,
  });
}
