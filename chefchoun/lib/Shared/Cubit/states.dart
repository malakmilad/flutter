abstract class AppStates {}

class AppInitialState extends AppStates {}

//Change Screen State
class AppBottomNavState extends AppStates {}

//Change Language State
class AppChangeLanguageState extends AppStates {}

//Change Theme State
class AppChangeModeState extends AppStates {}

//Home Screen Data States
class GetHomeDataLoadingState extends AppStates {}

class GetHomeDataSuccessState extends AppStates {}

class GetHomeDataErrorState extends AppStates {}

//WorkShops Data States
class GetWorkShopsDataLoadingState extends AppStates {}

class GetWorkShopsDataSuccessState extends AppStates {}

class GetWorkShopsDataErrorState extends AppStates {}

//About Data States
class GetAboutDataLoadingState extends AppStates {}

class GetAboutDataSuccessState extends AppStates {}

class GetAboutDataErrorState extends AppStates {}

//Room Screen Data States
class GetRoomDataLoadingState extends AppStates {}

class GetRoomDataSuccessState extends AppStates {}

class GetRoomDataErrorState extends AppStates {}

//Room Screen Data States
class SendRequestLoadingState extends AppStates {}

class SendRequestSuccessState extends AppStates {}

class SendRequestErrorState extends AppStates {}

//check in Data States
class checkLoadingState extends AppStates {}

class checkSuccessState extends AppStates {}

class checkErrorState extends AppStates {}

//get Courses Chats States
class GetCourseChatLoadingState extends AppStates {}

class GetCourseChatSuccessState extends AppStates {}

class GetCourseChatErrorState extends AppStates {}

//get Trips Chats States
class GetTripChatLoadingState extends AppStates {}

class GetTripChatSuccessState extends AppStates {}

class GetTripChatErrorState extends AppStates {}

//get Messages States
class GetMessagesLoadingState extends AppStates {}

class GetMessagesSuccessState extends AppStates {}

class GetMessagesErrorState extends AppStates {}

//send Messages States
class SendMessagesSuccessState extends AppStates {}

class SendMessagesErrorState extends AppStates {}

//get Group Users States
class GetGroupUsersSuccessState extends AppStates {}

class GetGroupUsersErrorState extends AppStates {}

//Delete Account States
class DeleteAccountLoadingState extends AppStates {}

class DeleteAccountSuccessState extends AppStates {}

class DeleteAccountErrorState extends AppStates {}
