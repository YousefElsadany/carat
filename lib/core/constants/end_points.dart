class EndPoints {
  static const baseUrl = "https://api.roaseem.magdsofteg.xyz/api/";
  static const imageBaseUrl = "";
  static const socketUrl = "wss://socket.marathon.best/";
  static const epRegenirateOtp = "regenirate-otp";
  static const epLogin = "login";
  static const epLoginNafaz = "nafath/login";
  static const epLoginNafazCheck = "nafath/check-otp";
  static const epUserSearch = "userSearch";
  static const epVerifyPhone = "verify-phone";
  static const epRegisterPhone = "register-phone";
  static const epLogout = "logout";
  static const epRegister = "register";
  static const epResetPass = "reset-password";
  static const epUpdatePass = "update-password";
  static const epforgetPass = "forget-password";
  static const epGetProfile = "profile";
  static const epDeleteAccount = "delete-account";
  static const epDeleteImage = "delete-image/66";
  static const epUpdateProfile = "profile?_method=PUT";
  static const epAllMarketers = "allMarketers";
  static const epCompanies = "Companies";

  /// help
  static const epGetContactUs = "socialMedia";
  static const epComplaintsAndSuggestions = "complaintsStore";
  static const epGetPrivacyPolicy = "privacyPolicy";
  static const epGetTermAndConditions = "termAndConditions";
  static const epGetPropertyRights = "PropertyRights";

  /// Estate
  static const epGetCountries = "country";
  static epGetCities(int countryId) => "country/$countryId";
  static epGetAreas(int cityId) => "city/$cityId";
  static epUserById(int userId) => "getUser/$userId";
  static epUnitsById(int userId) => "userUnit/$userId";
  static const epGetProperties = "unit-property";
  static const epGetUnits = "unit";
  static const epUnitefilter = "unitefilter";
  static const epGetUnitStatistices = "unites-types-for-mobile";
  static epGetUnitStatisticesById(int userId) =>
      "unites-types-for-mobile-byId/$userId";
  static const epGetMyRealStates = "my-unites";

  /// Sliders Data
  static const epRegulations = "regulations";
  static const epNews = "News";
  static const epVerificationServices = "verificationServices";
  static const epGetCompaniesMarketers = "companiesMarketers";

  /// Favs
  static const epGetFavorites = "favorites";
  static epAddRemoveFavorites(int unitId) => "favorite-toggle/$unitId";

  /// Rates
  static epGetRates(int userId) => "getOne/$userId";
  static const epCreateRate = "createRate";

  /// Comments
  static epAddGetComments(int unitId) => "units/$unitId/comments";
  static epDeleteComment(int unitId) => "comments/$unitId";

  /// Units
  static const epAddEstate = "unit";
  static epUpdateEstate(int id) => "unit/$id";
  static epDeleteEstateImage(int id) => "delete-image/$id";

  /// My Orders
  static const epAddUpdateEstateRequest = "unitReqs";
  static const epGetMyEstatesRequests = "my-reqs";
  static const epFilterMyEstatesRequests = "filter";
  static epDeleteMyEstatesRequests(int requestId) => "unitReqs/$requestId";
  static const epGetCompaniesMarketersNames = "companiesMarketersNames";
  static const epGetAdsPeriods = "adPeriods";

  /// Notifications
  static const epGetNotifications = "notifications";
  static epDeleteNotification({required int id}) => "notifications/$id";

  /// Chats
  static const epGetRooms = "getRooms";
  static const epMakeRoom = "makeRoom";
  static const epSendMassage = "sendMassage";
  static epGetRoomMessages({required int roomId}) => "getMassage/$roomId";
  static epBlockRoom({required int roomId}) => "blockRoom/$roomId";
  static epUnBlockRoom({required int roomId}) => "unblockRoom/$roomId";
}
