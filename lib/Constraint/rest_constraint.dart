class RestConstants {


  static const String baseURL = "https://app.birajadairy.com/api/";
  static const String signup = "/v1/users/login-or-Register";
  static const String farmerSignup = "/v1/farmer/login-or-Register";


  static const String productList = "/v1/users/product-category-list?page=&limit=";

  /// Banner
  static const String banner = "https://app.birajadairy.com/api/v1/banner";


  /// ---------------- Users API -------------------------


  /// Address
  static const String addAddress = "/v1/addAddress";
  static const String updateAddress = "/v1/updateAddress";
  static const String deleteAddress = "/v1/removeAddress";
  static const String viewAllAddress = "/v1/addressHistory";
  static const String city = "/v1/getCityList";

  /// product category
  static const String productCategoryList = "/v1/product-category-list";
  static const String similarProduct = "/v1/similar-product";
  static const String userProductList = "/v1/product-list?";
  static const String userUpdate = "v1/order-update";

  /// View User
  static const String viewUser = "/v1/users/me";
  static const String userEdit = "/v1/users/update-profile-data";

  ///Logout
  static const String userLogout =  "/v1/users/logout";

  /// Order
  static const String userOrderHistoryList = "/v1/get-order-list";
  static const String orderCreate = "/v1/order-create";
  static const String orderUserUpdate = "/v1/order-update";



  /// --------------- Farmer API --------------------


  /// Profile
  static const String farmerEditProfile = "/v1/farmer/update-profile-data";
  static const String farmerInfo = "/v1/farmer/farmerInfo";

  /// Product
  static const String addProduct = "https://app.birajadairy.com/api/v1/farmer/addProduct";
  static const String updateProduct = "/v1/farmer/updateProduct";
  static const String deleteProduct = "/v1/farmer/deleteProduct";
  static const String postShowProduct = "/v1/farmer/showProduct";
  static const String getShowProduct = "/v1/farmer/product-list";
  static const String masterProduct = "/v1/getMasterProductList";
  static const String unitProduct = "/v1/getUnitList?";


  static const String similarSearch = "/v1/users/similar-search";

  /// Order
  static const String farmerOrder = "/v1/farmer/get-order-list";
  static const String orderUpdate = "/v1/farmer/order-update";


  /// payment
  static const String payment = "/v1/getAdminQrDetails";




  /// Logout
  static const String farmerLogout = "/v1/farmer/logout";


}