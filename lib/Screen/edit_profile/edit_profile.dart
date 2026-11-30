import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/edit_profile/api/bloc/user_update_bloc.dart';
import 'package:milk_basket/Screen/edit_profile/api/bloc/view_user_bloc.dart';
import 'package:milk_basket/Screen/edit_profile/api/entity/user_update_request.dart';
import 'package:milk_basket/Screen/edit_profile/api/state/view_user_state.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/bottombar_screen.dart';
import 'package:milk_basket/Utils/globalTextFiled.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/shared_prefrence_constraint.dart';
import '../../Utils/bottomsheet_header.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/globalButton.dart';
import '../../main.dart';
import 'api/entity/view_user_response.dart';
import 'api/state/user_update_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditProfileScreen> {
  CroppedFile? coverPhoto;
  bool imageSizeError = false;
  bool isEdit = false;
  dynamic profilePhotoSelect;

  TextEditingController nameController= TextEditingController();
  TextEditingController emailController= TextEditingController();
  TextEditingController mobileController = TextEditingController();

  ViewUserBloc viewUserBloc = ViewUserBloc();
  UserData userData = UserData();
  UserEditProfileBloc userEditProfileBloc = UserEditProfileBloc();
  UserEditProfileRequest userEditProfileRequest = UserEditProfileRequest();

  @override
  void initState() {
    listenForEditProfile();
    getAll();
    super.initState();
  }

  /// User Info Listener
  listenUserInfo() {
    viewUserBloc.viewUserState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.name!.isNotEmpty) {
          userData = value.data!.data!;
          nameController.text = userData.name.toString();
          emailController.text = userData.email.toString();
          mobileController.text = userData.mobile.toString();
          mobileController.text = userData.mobile.toString();

          SharedPreference.localStorage.setString(SharedPrefConstraint.userPhoto, userData.image!);
          profilePhotoSelect = SharedPreference.localStorage.getString(SharedPrefConstraint.userPhoto);

           setState(() {});
        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }});
  }

  getAll(){
    viewUserBloc.viewUser();
    listenUserInfo();
  }

  /// Edit Profile Listener
  listenForEditProfile() {
    userEditProfileBloc.userEditProfileState.listen((value) async {
      if (value.isCompleted()) {
          setState(() {});
        //  AppUtils.backScreen(context);
          "User Profile Edit!".showToast(context);

      }
      if (value.isError()) {
        value.data!.error!.message.toString().showToast(context);
        setState(() {});
      }
    });
  }

  Widget _userProfileViewMain(Size size, context) => StreamBuilder<ViewUserState>(
    stream: viewUserBloc.viewUserState,
    builder: (context, snapshot) {
      final viewUserState = snapshot.data;
      if (viewUserState == null) {
        // Handle the case where snapshot.data is null
        return SizedBox(
          height: size.height * 0.7,
          child: Center(
            child: CustomLoader(size: size.width * 0.2),
          ),
        );
      }
      if (viewUserState.isLoading()) {
        return SizedBox(
          height: size.height * 0.7,
          child: Center(
            child: CustomLoader(size: size.width * 0.2),
          ),
        );
      }
      if (viewUserState.isCompleted()) {
        return mainWidget1(size);
      }
      if (viewUserState.isError()) {
        return mainWidget1(size);
      }
      return mainWidget1(size);
    },
  );



  /// Stream Builder
  Widget _editUserProfileMain(Size size,context) => StreamBuilder<UserEditProfileState>(
      stream: userEditProfileBloc.userEditProfileState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Center(
            child: CustomLoader(size: size.width * 0.2),
          );
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget1(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget1(size);
        }
        return mainWidget1(size);
      });



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    return   WillPopScope(
        onWillPop: () async {
          AppUtils.backScreen(context);
          return false;
    },
      child: Scaffold(
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: "Edit Profile",
              onTap: () => AppUtils.backScreen(context),
            ),
            // mainWidget1(size),
        isEdit == true ? _editUserProfileMain(size,context) : _userProfileViewMain(size,context)

        ],
        ),
        bottomNavigationBar: SizedBox(
          height: MediaQuery.of(context).size.height * 0.07,
          child: Padding(
            padding: EdgeInsets.only(
                bottom: size.height * 0.011, left: size.width * 0.15,right: size.width * 0.15),
            child: GlobalButton(
              onTap: () async {
                setState(() {
                  isEdit = true;
                });
                userEditProfileRequest.name = nameController.text;
                userEditProfileRequest.mobile = mobileController.text;
                userEditProfileRequest.email = emailController.text;
                userEditProfileRequest.image= coverPhoto == null ? null :  await MultipartFile.fromFile(
                    coverPhoto!.path, filename: coverPhoto?.path
                    .split('/')
                    .last);
                userEditProfileBloc.userEditProfileDS(
                    editProfileRequest:
                    userEditProfileRequest);
                StringErrorConstraint.editProfile1.showToast(context);

                AppUtils.backScreen(context);
              },
              buttonName: "Save your Profile",
              height: size.height * 0.07,
              width: size.width * 0.43,
              borderWidth: size.height * 0.002,
              fontSize: size.height * 0.02,
              color: ColorConstraint.appSecondaryColor,
              textColor: ColorConstraint.appPrimaryColor,
              borderColor: ColorConstraint.appPrimaryColor,
            ),
          ),
        ),
      ),
    );
  }


  /// Main Widget

  mainWidget1(Size size) {
    return Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical : size.height * 0.02,horizontal: size.width*0.03),
          child: SingleChildScrollView(
            child: Column(
              children: [

                ///User Profile Pic
                Stack(
                  children: [
                    ClipOval(
                        child: coverPhoto != null ?
                        ClipOval(
                          child: Container(
                            height: size.height * 0.15,
                            width: size.height * 0.15,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: ColorConstraint
                                      .appSecondaryColor),
                            ),
                            child: Image.file(
                              File(coverPhoto!.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ) : profilePhotoSelect != "" ?
                        ClipOval(
                          child: InkWell(
                            onTap: (){
                              chooseFromGalleryOrCamera();
                            },
                            child: Container(
                              height: size.height * 0.15,
                              width: size.height * 0.15,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: ColorConstraint
                                        .appSecondaryColor),
                              ),
                              child: Image.network(
                                profilePhotoSelect,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        )
                            : InkWell(
                          onTap: () {
                            chooseFromGalleryOrCamera();
                          },
                          child: Container(
                            height: size.height * 0.15,
                            width: size.height * 0.15,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: ColorConstraint
                                      .appSecondaryColor),
                            ),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.black,
                              size: size.width * 0.08,
                            ),
                          ),
                        )

                    ),
                    coverPhoto != null || profilePhotoSelect != ""
                        ? Positioned(
                        left: size.width * 0.22,
                        top: size.height * 0.091,
                        child: InkWell(
                          onTap: () {

                            setState(() {
                              coverPhoto = null;
                              profilePhotoSelect = "";
                              // SharedPreference.localStorage.setString(SharedPrefConstraint.userPhoto, userData);
                            });
                          },
                          child: Container(
                            height: size.height * 0.07,
                            width: size.width * 0.07,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorConstraint.appPrimaryColor,
                            ),
                            child: const Icon(
                              Icons.delete,
                              color:
                              ColorConstraint.appSecondaryColor,
                            ),
                          ),
                        ))
                        : const SizedBox.shrink(),
                  ],
                ),

                /// name
                GlobalTextFiled(
                    controller: nameController,
                    validate: (value) {
                      return null;
                    },
                    maxLine: 1,
                    autofocus: false,
                    isRequired: true,
                    inputType: TextInputType.text,
                    hintName: StringHintConstraint.enterYourName,
                    titleName: StringConstraint.name,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.sentences,
                    inputFormatters: const []),

                /// Email
                GlobalTextFiled(
                    controller: emailController,
                    validate: (value) {
                      return null;
                    },
                    maxLine: 1,
                    autofocus: false,
                    readOnly: false,
                    isRequired: true,
                    inputType: TextInputType.text,
                    hintName: StringHintConstraint.enterYourName,
                    titleName: StringConstraint.emailID,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.sentences,
                    inputFormatters: const []),

                /// phone
                GlobalTextFiled(
                    controller: mobileController,
                    validate: (value) {
                      return null;
                    },
                    maxLine: 1,
                    autofocus: false,
                    readOnly: true,
                    isRequired: true,
                    inputType: TextInputType.text,
                    hintName: StringHintConstraint.enterYourName,
                    titleName: StringConstraint.mobileNo,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.sentences,
                    inputFormatters: const []),
              ],
            ),
          ),
        ),
      );
  }

  chooseFromGalleryOrCamera() {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Container(
                  height: size.height * 0.23,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(15),
                          topLeft: Radius.circular(15))),
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        BottomSheetHeader(
                          text: StringConstraint.chooseFrom,
                          size: size,
                          onTap: () {
                            Navigator.pop(context);
                          },
                          showFilterIcon: false,
                        ),
                        Container(
                          height: size.height,
                          width: size.width,
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  addImageFunction(0);
                                  AppUtils.backScreen(context);
                                },
                                child: SizedBox(
                                  height: size.height * 0.05,
                                  width: size.width * 0.4,
                                  child: ListTile(
                                    title: Icon(
                                      Icons.photo_outlined,
                                      size: size.width * 0.075,
                                      color: Colors.black,
                                    ),
                                    trailing: Text(
                                      StringConstraint.gallery,
                                      style: GlobalFontStyle.productPriceFontStyle(context),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: size.height * 0.01,
                              ),
                              InkWell(
                                onTap: () {
                                  addImageFunction(1);
                                  AppUtils.backScreen(context);
                                },
                                child: SizedBox(
                                  height: size.height * 0.05,
                                  width: size.width * 0.4,
                                  child: ListTile(
                                    title: Icon(Icons.camera_alt_outlined,
                                        size: size.width * 0.075,
                                        color: Colors.black),
                                    trailing: Text(StringConstraint.camera,
                                        style: GlobalFontStyle.productPriceFontStyle(context)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              });
        });
  }

  getUserSelectedImage(ImageSource imageSource) async {
    try {
      final ImagePicker picker = ImagePicker();
      final pickedFile =
      await picker.pickImage(source: imageSource, imageQuality: 20);
      File file = File(pickedFile!.path);
      final bytes = file.readAsBytesSync().lengthInBytes;
      final kb = bytes / 1024;
      final mb = kb / 1024;
     if (mb < 10.00) {
        CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: pickedFile.path,

            compressFormat: ImageCompressFormat.png,
          cropStyle: CropStyle.rectangle,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9
            ],
          uiSettings: [
            AndroidUiSettings(
                toolbarTitle: 'Crop Your Image',
                toolbarWidgetColor: Colors.black,
                toolbarColor: ColorConstraint.appSecondaryColor,
                initAspectRatio: CropAspectRatioPreset.ratio16x9),
            IOSUiSettings(
              title: 'Crop Your Image',
            )
          ],
        );
        return croppedFile;
      } else {
        setState(() {
          imageSizeError = true;
        });
        //print('Your Image is too large, Maximum allowed size is 10 MB');
      }
    } catch (e) {
      setState(() {
        imageSizeError = false;
      });
      debugPrint(e.toString());
    }
  }

  addImageFunction(int i) async {
    try {
      if (i == 0) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.gallery);
        // ignore: unnecessary_null_comparison
        if (imageData != null) {
            setState(() {
              coverPhoto = imageData;
            });

        } else {
        }
      } else if (i == 1) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.camera);
        // ignore: unnecessary_null_comparison
        if (imageData != null) {
            setState(() {
              coverPhoto = imageData;
            });
        } else {
        }
      }
    } catch (e) {
      //print("Something Went Wrong");
    }
  }
}
