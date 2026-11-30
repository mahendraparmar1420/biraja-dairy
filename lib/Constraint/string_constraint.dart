///File name : string_constraint.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : all app label text,all app hint text,all app error text,all app font

class StringConstraint {

  static const String appName = "Biraja Dairy";

  static const  signUP = "Sign Up";
  static const  signIN = "Sign In";
  static const logIn = "Login";
  static const user = "User";
  static const farmer = "Farmer";
  static const loginFarmer = "Login as a ";
  static const String somethingWrong = "Something Wrong";



  ///Database Filed
  static const users = 'users';
  static const id = 'id';
  static const productName = 'productName';
  static const productQty = 'productQty';
  static const productUnit = 'productUnit';
  static const productPrice = "productPrice";
  static const productImage = "productImages";
  static const productId = "productId";
  static const productDiscount = "productDiscount";
  static const productPurchaseDate = "Order Date:";

  static const name = "Name";
  static const namea= "Name:";
  static const product = "Product";
  static const camera = "Camera";
  static const String chooseFrom = "Choose From";
  static const gallery = "Gallery";
  static const addProfilePhoto = "Add Profile Photo";
  static const mobileNo = "Mobile Number";
  static const emailID = "Email Id";
  static const passWorld = "Password";
  static const cartDetails = "My Cart";
  static const menu = "Menu";
  static const orderHistory ="Order History";
  static const productAdd ="Add Product";
  static const saveAddress ="Save Address";

  static const paymentHistory ="Payment History";
  static const editProfile ="Edit Profile";
  static const userAddress ="Address";
  static const verifyYorMobile = "Verify your mobile number";
  static const otpVerification = "OTP Verification";
  static const resentOtp = "Resent OTP";
  static const continueButton = "Continue";
  static const productDetails = "Product Details";
  static const rs = "₹";
  static const confirmButton = "Confirm";
  static const delete = "Delete";
  static const description = "Description";

  static const viewBill = "View Bill";
  static const seeMore = "See More";
  static const total = "Total: ";
  static const orderDetails = "Order Details";
  static const status = "Status:";
  static const grandTotal = "Grand Total: ";
  static const products = "Products";
  static const sellerDetails = "Seller Details";
  static const categories = "Categories";
  static const quantity = "Quantity";
  static const farmerName = "Farmer Name: ";
  static const price = "Product Price";
  static const address = "Address";
  static const updateProduct ="Update Product";
  static const updateAddress ="Update Address";
  static const selectAddress ="Select Address";
  static const showAllAddress ="Show All Address";
  static const continues ="Continue";
  static const selectImage = "Please Select Image";
  static const selectQrCode = "Please Upload Your Qr Code";
  static const title = "Title";
  static const cropImage = "Crop Image";
  static const addAddress ="Add Address";
  static const houseFlatNo ="House/Flat No.";
  static const localityArea ="Locality/Area";
  static const titleAddress ="Landmark";
  static const postCode ="Post Code";
  static const profileSave = "Save Your Profile";
  static const checkOut = "Checkout";
  static const productID = "product Id";
  static const uniqueID = "unique Id";
  static const uniqueId = "unique Id:";
  static const countryCode = "+91";
  static const logOut = "Logout";



  ///--------------- order enum ----------------------------------
  static const pending = "Pending";
  static const accept = "Accepted";
  static const dispatch = "Dispatched";
  static const onTheWay = "On The Way";
  static const   completed = "Completed";

 // ----------- Payment enum ---------------
  static const payment = "Payment";
  static const successful = "Successful";
  static const fail = "Fail";
  static const upiId = "Upi Id";



  static const tryDescription ="Milk is a dairy product that is typically a white liquid produced by the mammary glands of mammals, most commonly cows. It is a nutrient-rich food that is consumed around the world and is often considered a staple in many diets."
  "Milk is a good source of protein, vitamins, and minerals, including calcium, vitamin D, and potassium. It can be consumed on its own or used as an ingredient in a variety of dishes, such as cereal, coffee, tea, smoothies, and baked goods."
      "Milk is available in many different varieties, including whole milk, skim milk, and low-fat milk. Whole milk has a higher fat content than skim or low-fat milk, while skim milk has had most of the fat removed. Low-fat milk is similar to skim milk, but has a slightly higher fat content."
      "There are also many types of milk that are made from other animals, such as goats, sheep, and buffalo. These types of milk may have a slightly different taste and nutrient profile compared to cow's milk.";



  static const alreadyHaveAnAccount = "Already have an account ?";
  static const doNotHaveAnAccount = "Don't have an account ?";
  static const farmerSignIn = "Farmer";


  /// Exception
  static String serverError =
      'Couldn\'t connect with server. Please try again.';
  static const String invalidOTP = "Invalid OTP";
  static const String enterValidOTP = "Enter Valid OTP";
  static const String noDataFound = "No Data Found";

  static String somethingWrong2 = 'Something went wrong, please try again!';
  static String somethingWrong3 =
      'Something went wrong, please Delete and try again!';

  static String errorStatusCodeText =
      "  static String errorStatusCodeText  = Error Occurred while Communication with Server with StatusCode";
  static String communicationError = "Error During Communication";
  static String invalidRequestText = "Invalid Request";
  static String unAuthorisedText = "Unauthorised";
  static String invalidInput = "Invalid Input";



}
class StringHintConstraint{
  static const enterYourName = "Enter Your Name";
  static const enterYourMobileNo = "Enter Your Mobile Number";
  static const enterYourEmailID = "Enter Your Email ID";
  static const enterYourOTP = "Enter Your OTP we've texted you at ";
  static const enterYourPassWorld = "Enter Your Password";
  static const entreTitle = "Enter Title";
  static const entrePrice = "Enter Price";
  static const entreQuantity = "Enter Quantity";
  static const entreDescription = "Enter Description";
  static const entreHouseFlatNo = "Please enter House/Flat No.";
  static const entreLocalityArea = "Please enter Locality/Area";
  static const entreAddress = "Please enter Landmark";
  static const entrePostCode = "Please enter Post Code";
  static const entreCityName = "City Name";
  static const entreUpiId = "Please Enter Your Upi Id";
  static const enterAddress = "Enter Your Address";






}
class StringErrorConstraint{
  static const numberValidException = "Please enter valid number";
  static const entreText = "Please enter some text";
  static const entreYourName = "Please Enter Your Name";
  static const entreHouseNo = "Please Enter Your House/Falt No.";
  static const entreLocalityArea = "Please Enter Your Locality/Area";
  static const entreAddress = "Please Enter Your Address";
  static const entreCityName = "Please Select City";
  static const entreUpiId = "Please Enter Upi Id";
  static String enterYourEmail = "Enter Your Email id";
  static String enterValidEmail = "Please Enter Valid Email id";
  static String enterValidPass = "Please Enter Valid Password";
  static String enterValidMobileN0 = "Please Enter Valid Mobile No.";
  static String enterYourPassword = "Please Enter Your Password";
  static String enterYourName = "Please Enter Your Name";
  static String enterYourMobileNo = "Please Enter Your MobileNo.";
  static String otpInValid = "OTP Invalid!!!";
  static String otpVerified = "OTP Verified!!!";
  static String enterYourHouseAndFlatNo = "Please Enter Your House And Flat No.";
  static String enterYourLocalityAndArea = "Please Enter Your Locality/Area";
  static String enterYourAddress = "Please Enter Your Address";
  static String enterLandMark = "Please Enter Your LandMark";
  static String enterYourPostcode = "Please Enter Your Postcode";
  static String enterValidPostcode = "Please Valid Enter Postcode";
  static String selectCityName = "Please Select City";
  static String enterProductTitle= "Please Enter Your Product Title";
  static String enterProductprice= "Please Enter Your Product Price";
  static String enterProductquantity= "Zero Quantity Not Accepted";
  static String enterProductpriceq= "Zero Price Not Accepted";
  static String enterProductqty= "Please Enter Your Product Quantity";
  static String enterProductdescription= "Please Enter Your Product Description";
  static String enterProductcategories= "Please Select Categories";
  static String editProfile1= "User Profile Edit!";






  static const imageSelect = "Please select Image";
  static const categoryError = "Please Select Category";







}