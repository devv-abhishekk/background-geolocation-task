import 'package:task/data/models/selected_address_model.dart';
import 'package:task/data/models/user_model.dart';

class AppSingleton {
  static UserModal? userModel;
  static String userId = "";
  static String mobileNumber = "";
  static String fullName = "";
  static SelectedAddressModel? selectedObj;
}
