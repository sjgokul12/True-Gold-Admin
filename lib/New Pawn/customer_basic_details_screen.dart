import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'jewel_details_screen.dart';

class CustomerBasicDetailsScreen extends StatefulWidget {
  const CustomerBasicDetailsScreen({super.key});

  @override
  State<CustomerBasicDetailsScreen> createState() => _CustomerBasicDetailsScreenState();
}

class _CustomerBasicDetailsScreenState extends State<CustomerBasicDetailsScreen> {
  final TextEditingController _nameController     = TextEditingController();
  final TextEditingController _mobileController   = TextEditingController();
  final TextEditingController _altPhoneController = TextEditingController();
  final TextEditingController _addressController  = TextEditingController();
  final TextEditingController _pinController      = TextEditingController();
  String? _selectedCity;
  String? _selectedIdType;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _altPhoneController.dispose();
    _addressController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFFB9B9B9),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0x4D000000), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0x4D000000), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Color(0xFF5009A7), width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      filled: true,
      fillColor: Colors.white,
      counterText: '',
    );
  }

  TextStyle _labelStyle() => const TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xFF2E3D3A),
  );

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFFFFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: Column(
          children: [

            // STATUS BAR
            Container(
              width: double.infinity,
              height: screenHeight * 0.038,
              color: const Color(0xFFFFFFFF),
            ),

            // APP BAR
            Container(
              width: double.infinity,
              height: 56,
              color: const Color(0xFF5009A7),
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.044),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios,
                        color: Colors.white, size: 20),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  const Text(
                    'New Pawn',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),

            // STEP INDICATOR — fixed, never scroll
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.018,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStep(1, 'Customer\nDetails', true),
                  _buildLine(),
                  _buildStep(2, 'Gold\nDetails', false),
                  _buildLine(),
                  _buildStep(3, 'Loan\nDetails', false),
                  _buildLine(),
                  _buildStep(4, 'Locker\nDetails', false),
                  _buildLine(),
                  _buildStep(5, 'Review\nDetails', false),
                ],
              ),
            ),

            // SCROLLABLE BODY
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.044,
                  vertical: screenHeight * 0.022,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Title
                    const Text(
                      'Customer Basic Details',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5009A7),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.022),

                    // Customer Name
                    Text('Customer Name *', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _nameController,
                        decoration: _inputDecoration('Enter full name'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Mobile Number
                    Text('Mobile number', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: _inputDecoration('Enter 10 Digit mobile number'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Alternative Phone
                    Text('Alternative phone ( Optional )', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _altPhoneController,
                        keyboardType: TextInputType.phone,
                        decoration: _inputDecoration('Enter alternative phone number'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Address
                    Text('Address', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 112,
                      child: TextField(
                        controller: _addressController,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: _inputDecoration('Address'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // City + Pin Code row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // City / District
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('City / District', style: _labelStyle()),
                              SizedBox(height: screenHeight * 0.008),
                              Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: const Color(0x4D000000),
                                    width: 1,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _selectedCity ?? 'Select City',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 12,
                                        color: _selectedCity == null
                                            ? const Color(0xFFB9B9B9)
                                            : const Color(0xFF2E3D3A),
                                      ),
                                    ),
                                    Image.asset('assets/click.png',
                                        width: 18, height: 18,
                                        fit: BoxFit.contain),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.033),

                        // Pin Code
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Pin Code', style: _labelStyle()),
                              SizedBox(height: screenHeight * 0.008),
                              SizedBox(
                                height: 44,
                                child: TextField(
                                  controller: _pinController,
                                  keyboardType: TextInputType.number,
                                  maxLength: 6,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  decoration: _inputDecoration('6-Digit pin'),
                                  style: const TextStyle(
                                      fontFamily: 'Inter', fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // City / District label (before capture)
                    Text('City / District', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),

                    // Capture Photo
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFCB9F42),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/Capture.png',
                                width: 26, height: 26,
                                fit: BoxFit.contain,
                                color: Colors.white),
                            SizedBox(width: screenWidth * 0.025),
                            const Text('Capture  Photo',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              )),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Id Proof Type
                    Text('Id Proof Type', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    Container(
                      width: double.infinity,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: const Color(0x4D000000),
                          width: 1,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedIdType ?? 'Select Id type',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              color: _selectedIdType == null
                                  ? const Color(0xFFB9B9B9)
                                  : const Color(0xFF2E3D3A),
                            ),
                          ),
                          Image.asset('assets/click.png',
                              width: 18, height: 18,
                              fit: BoxFit.contain),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Upload ID Proof
                    Text('Upload  ID proof', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFCB9F42),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/Upload.png',
                                width: 26, height: 26,
                                fit: BoxFit.contain,
                                color: Colors.white),
                            SizedBox(width: screenWidth * 0.025),
                            const Text('Upload Document',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              )),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.14),

                    // Continue
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const JewelDetailsScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5009A7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.12,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.02),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildStep(int step, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFFCB9F42)
                : const Color(0xFF364153),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$step',
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: isActive
                ? const Color(0xFFCB9F42)
                : const Color(0xFF000000),
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildLine() {
    return Expanded(
      child: Container(
        height: 1.5,
        color: const Color(0xFF5009A7),
        margin: const EdgeInsets.only(bottom: 28),
      ),
    );
  }
}