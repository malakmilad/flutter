abstract class LoginRegisterStates {}

class LoginRegisterInitialState extends LoginRegisterStates {}

//Password Visibility States
class LoginRegisterChangePasswordVisibilityState extends LoginRegisterStates {}

//Image Picked States
class LoginRegisterProfileImagePickedSuccessState extends LoginRegisterStates {}

class LoginRegisterProfileImagePickedErrorState extends LoginRegisterStates {}

//Login Register States
class LoginRegisterLoadingState extends LoginRegisterStates {}

class LoginRegisterSuccessState extends LoginRegisterStates {}

class LoginRegisterErrorState extends LoginRegisterStates {}
class LoginRegisterTimerState extends LoginRegisterStates {}
