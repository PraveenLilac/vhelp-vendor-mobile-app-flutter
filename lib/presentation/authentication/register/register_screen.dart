import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/widgets/upload_profile.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/widgets/location_pickup_from_map.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/custom_textfield.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/mob_text_field.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/header.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/dropdown.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/authentication/authentication_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _vendorNameController = TextEditingController();
  final _licenseController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _tradeNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();

  String? _selectedService;
  String? _selectedCategory;
  String? _phoneNumber;
  double? _latitude;
  double? _longitude;
  final String screenKey = "register-screen";

  // Error states
  String? _fullNameError;
  String? _companyNameError;
  String? _serviceError;
  String? _categoryError;
  String? _locationError;
  String? _emailError;
  String? _phoneError;

  List<String> _services = [];
  final List<String> _categories = [
    'Cleaning',
    'Plumbing',
    'Electrical',
    'Carpentry'
  ];

  @override
  Widget build(BuildContext context) {
    // Fetch services on first build if not loaded
    final authState = context.watch<AuthenticationBloc>().state;
    if ((authState.services ?? []).isNotEmpty && _services.isEmpty) {
      _services = (authState.services ?? [])
          .map((e) => (e['title'] ?? '').toString())
          .where((s) => s.isNotEmpty)
          .toList();
    }
    if ((authState.services ?? []).isEmpty) {
      context
          .read<AuthenticationBloc>()
          .add(const AuthenticationEvent.getAllServiceRequested());
    }
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                EntryAnimation(
                  screenKey: screenKey,
                  delay: const Duration(milliseconds: 100),
                  child: HeaderView(
                    back: Images.left,
                    loginImage: Images.register,
                  ),
                ),
                Container(
                  width: width,
                  padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.RADIUS_LARGE),
                      topRight: Radius.circular(Dimensions.RADIUS_LARGE),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 200),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Let's Register",
                              style: poppinsBold.copyWith(
                                fontSize: Dimensions.fontSizeOverLarge,
                                color: const Color(0xff001942),
                              ),
                            ),
                            Text(
                              "Account",
                              style: poppinsBold.copyWith(
                                fontSize: Dimensions.fontSizeOverLarge,
                                color: const Color(0xff001942),
                              ),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            Text(
                              "Fill out the form below to get started. Your journey begins here",
                              style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                      // Full Name
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 300),
                        child: Text(
                          "Full Name",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 300),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              hintText: 'Enter your name',
                              controller: _fullNameController,
                              onChanged: (value) {
                                setState(() {
                                  _fullNameError = null;
                                });
                              },
                            ),
                            if (_fullNameError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _fullNameError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                      // Company/Vendor Name
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 400),
                        child: Text(
                          "Company Name",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 400),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              hintText: 'Enter your company name',
                              controller: _vendorNameController,
                              onChanged: (value) {
                                setState(() {
                                  _companyNameError = null;
                                });
                              },
                            ),
                            if (_companyNameError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _companyNameError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                      // Service Type
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 500),
                        child: Text(
                          "Service Type",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 500),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomDropdown(
                              items: _services,
                              selectedItem: _selectedService,
                              onChanged: (value) {
                                setState(() {
                                  _selectedService = value;
                                  _serviceError = null;
                                });
                              },
                              hintText: Text(
                                'Select Service',
                                style: poppinsRegular.copyWith(
                                  fontSize: Dimensions.fontSizeDefault,
                                  color: Theme.of(context).shadowColor,
                                ),
                              ),
                              iconPath: Images.arrow,
                              textStyle: poppinsRegular.copyWith(
                                fontSize: Dimensions.fontSizeDefault,
                                color: Theme.of(context).shadowColor,
                              ),
                              focusNode: FocusNode(),
                              focusColor:
                                  Theme.of(context).secondaryHeaderColor,
                            ),
                            if (_serviceError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _serviceError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                      // Location
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 700),
                        child: Text(
                          "Location",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 700),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              hintText: 'Search for your location',
                              controller: _locationController,
                              onTap: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SelectLocationFromMap(),
                                  ),
                                );
                                if (result is LocationResult) {
                                  setState(() {
                                    _locationController.text = result.address ??
                                        '${result.latitude}, ${result.longitude}';
                                    _latitude = result.latitude;
                                    _longitude = result.longitude;
                                    _locationError = null;
                                  });
                                }
                              },
                              trailing: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: SvgPicture.asset(Images.location),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _locationError = null;
                                });
                              },
                            ),
                            if (_locationError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _locationError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                      // Phone Number
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 800),
                        child: Text(
                          "Phone Number",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 800),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MobTextField(
                              controller: _phoneController,
                              onChanged: (value) {
                                setState(() {
                                  _phoneNumber = value;
                                  _phoneError = null;
                                });
                              },
                            ),
                            if (_phoneError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _phoneError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                      // Email
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 900),
                        child: Text(
                          "Email",
                          style: poppinsMedium.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 900),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(
                              hintText: 'Email',
                              controller: _emailController,
                              textInputType: TextInputType.emailAddress,
                              onChanged: (value) {
                                setState(() {
                                  _emailError = null;
                                });
                              },
                            ),
                            if (_emailError != null)
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 8.0, left: 12.0),
                                child: Text(
                                  _emailError!,
                                  style: poppinsRegular.copyWith(
                                    color: Colors.red,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

                      // Register Button
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: const Duration(milliseconds: 1000),
                        child: CustomButton(
                          onPress: () {
                            _validateAndNavigate(context);
                          },
                          color: AppColors.lightGreen,
                          widget: Container(
                            height: height * 0.063,
                            child: Center(
                              child: Text(
                                "Continue",
                                style: poppinsBold.copyWith(
                                  color: Colors.white,
                                  fontSize: Dimensions.fontSizeDefault,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _validateAndNavigate(BuildContext context) {
    setState(() {
      // Clear previous errors
      _fullNameError = null;
      _companyNameError = null;
      _serviceError = null;
      _categoryError = null;
      _locationError = null;
      _emailError = null;
      _phoneError = null;
    });

    bool isValid = true;

    // Validate Full Name
    if (_fullNameController.text.trim().isEmpty) {
      setState(() {
        _fullNameError = 'Please enter your name';
      });
      isValid = false;
    }

    // Validate Company Name
    if (_vendorNameController.text.trim().isEmpty) {
      setState(() {
        _companyNameError = 'Please enter company name';
      });
      isValid = false;
    }

    // Validate Service
    if (_selectedService == null || _selectedService!.isEmpty) {
      setState(() {
        _serviceError = 'Please select a service';
      });
      isValid = false;
    }

    // Validate Category (only if service is not Maid Service)
    if (_selectedService != null && _selectedService != 'Maid Service') {
      if (_selectedCategory == null || _selectedCategory!.isEmpty) {
        setState(() {
          _categoryError = 'Please select a category';
        });
        isValid = false;
      }
    }

    // Validate Location
    if (_locationController.text.trim().isEmpty) {
      setState(() {
        _locationError = 'Please enter location';
      });
      isValid = false;
    }

    // Validate Phone
    if (_phoneNumber == null || _phoneNumber!.trim().isEmpty) {
      setState(() {
        _phoneError = 'Please enter phone number';
      });
      isValid = false;
    }

    // Validate Email
    if (_emailController.text.trim().isEmpty) {
      setState(() {
        _emailError = 'Please enter email';
      });
      isValid = false;
    } else if (!_emailController.text.contains('@')) {
      setState(() {
        _emailError = 'Please enter valid email';
      });
      isValid = false;
    }

    // Validate coordinates
    if (_latitude == null || _longitude == null) {
      setState(() {
        _locationError = 'Please select location from map';
      });
      isValid = false;
    }

    if (isValid) {
      // Get service ID from services list
      final authState = context.read<AuthenticationBloc>().state;
      final selectedServiceData = (authState.services ?? []).firstWhere(
        (service) => service['title'] == _selectedService,
        orElse: () => <String, dynamic>{},
      );

      final serviceId = selectedServiceData['id'] as int? ?? 1;

      // Create registration data to pass to next screen
      final registrationData = {
        'vendorName': _vendorNameController.text.trim(),
        'serviceId': serviceId,
        'categoryId': _selectedCategory != null ? 1 : null,
        'ownerName': _fullNameController.text.trim(),
        'regMobileNo': _phoneNumber,
        'email': _emailController.text.trim(),
        'cityId': 1, // Dummy city ID
        'areaId': 1, // Dummy area ID
        'latitude': _latitude!,
        'longitude': _longitude!,
      };

      // Navigate to logo upload page with registration data
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              LogoUploadPage(registrationData: registrationData),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _vendorNameController.dispose();
    _licenseController.dispose();
    _zipCodeController.dispose();
    _tradeNameController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
