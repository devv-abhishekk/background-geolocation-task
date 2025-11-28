// ignore_for_file: constant_identifier_names

enum OTPValidateFrom {
  LOGIN,
  LOGIN_WITH_EXIST_USER,
  SINGUP,
  CHANGE_PIN,
  FORGOT_PIN,
  CHANGE_LANGUAGE,
  LOAN_APPLIED,
}

enum SuccessScreen {
  PIN_GENERATE,
  ACCOUNT_CREATED,
  BANK_ADDED,
  APPLY_LOAN,
  MOBILE_UPDATED,
  EMI_PAID,
}

enum SupportType {
  CUSTOMER,
}

enum EMIScheduleType {
  SUCCESS,
  VIEW_SCHEDULE,
}

enum ConnectivityState {
  connected,
  disconnected,
}
