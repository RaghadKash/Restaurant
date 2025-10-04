abstract class AuthStates {}

class InitialState extends AuthStates {}

class SuccessStoreDeviceTokenState extends AuthStates {}

class ErrorStoreDeviceTokenState extends AuthStates {}

class LoadingStoreDeviceTokenState extends AuthStates {}

class SuccessLoginState extends AuthStates {}

class LoadingLoginState extends AuthStates {}

class ErrorLoginState extends AuthStates {}

class SuccessRegState extends AuthStates {}

class LoadingSendPhoneForForgotPasswordState extends AuthStates {}

class ErrorSendPhoneForForgotPasswordState extends AuthStates {}

class SuccessSendPhoneForForgotPasswordState extends AuthStates {}
class LoadingResendPasswordState extends AuthStates {}

class ErrorResendPasswordState extends AuthStates {}

class SuccessResendPasswordState extends AuthStates {}

class LoadingRegState extends AuthStates {}

class ErrorRegState extends AuthStates {}
class SuccessRegUserState extends AuthStates {}

class LoadingRegUserState extends AuthStates {}

class SuccessChangeColorState extends AuthStates {}
class ErrorChangeColorState extends AuthStates {}

class ErrorRegUserState extends AuthStates {}

class ChangePasswordStates extends AuthStates {}

class SuccessForgotPasswordState extends AuthStates {}

class LoadingForgotPasswordState extends AuthStates {}

class ErrorForgotPasswordState extends AuthStates {}

class SuccessCheckForgotPasswordState extends AuthStates {}

class LoadingCheckForgotPasswordState extends AuthStates {}

class ErrorCheckForgotPasswordState extends AuthStates {}

class SuccessResetPasswordState extends AuthStates {}

class LoadingResetPasswordState extends AuthStates {}

class ErrorResetPasswordState extends AuthStates {}



