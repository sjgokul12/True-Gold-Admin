import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'loan_information_screen.dart';

class JewelDetailsScreen extends StatefulWidget {
  const JewelDetailsScreen({super.key});

  @override
  State<JewelDetailsScreen> createState() => _JewelDetailsScreenState();
}

class _JewelDetailsScreenState extends State<JewelDetailsScreen> {
  final TextEditingController _grossWeightController    = TextEditingController();
  final TextEditingController _stoneWeightController    = TextEditingController();
  final TextEditingController _goldRateController       = TextEditingController(text: '6500');
  final TextEditingController _goldValuationController  = TextEditingController();
  String? _selectedOrnament;
  String _selectedPurity = '22K';

  @override
  void dispose() {
    _grossWeightController.dispose();
    _stoneWeightController.dispose();
    _goldRateController.dispose();
    _goldValuationController.dispose();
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

            // STEP INDICATOR — fixed
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.018,
              ),
              child: ClipRect(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStep(1, 'Customer\nDetails', true),
                    _buildLine(),
                    _buildStep(2, 'Gold\nDetails', true),
                    _buildLine(),
                    _buildStep(3, 'Loan\nDetails', false),
                    _buildLine(),
                    _buildStep(4, 'Locker\nDetails', false),
                    _buildLine(),
                    _buildStep(5, 'Review', false),
                  ],
                ),
              ),
            ),

            // SCROLLABLE BODY
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.044,
                  vertical: screenHeight * 0.022,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Title
                    const Text(
                      'Jewellery Details',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5009A7),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.022),

                    // Ornament Type
                    Text('Ornament type', style: _labelStyle()),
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
                            _selectedOrnament ?? 'Select ornament type',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              color: _selectedOrnament == null
                                  ? const Color(0xFFB9B9B9)
                                  : const Color(0xFF2E3D3A),
                            ),
                          ),
                          Image.asset('assets/click.png',
                              width: 18, height: 18, fit: BoxFit.contain),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Gross Weight + Stone Weight row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Gross Weight
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Gross Weight ( g )', style: _labelStyle()),
                              SizedBox(height: screenHeight * 0.008),
                              SizedBox(
                                height: 44,
                                child: TextField(
                                  controller: _grossWeightController,
                                  keyboardType: TextInputType.number,
                                  decoration: _inputDecoration('00'),
                                  style: const TextStyle(
                                      fontFamily: 'Inter', fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.033),

                        // Stone Weight
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Stone Weight', style: _labelStyle()),
                              SizedBox(height: screenHeight * 0.008),
                              SizedBox(
                                height: 44,
                                child: TextField(
                                  controller: _stoneWeightController,
                                  keyboardType: TextInputType.number,
                                  decoration: _inputDecoration('00'),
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

                    // Net Weight
                    Text('Net Weight ( g )', style: _labelStyle()),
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
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        '00 grams',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFCB9F42),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Purity
                    Text('Purity', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    Row(
                      children: ['18K', '20K', '22K', '24K'].map((purity) {
                        final bool isSelected = _selectedPurity == purity;
                        return Padding(
                          padding: EdgeInsets.only(right: screenWidth * 0.025),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedPurity = purity),
                            child: Container(
                              width: 72,
                              height: 44,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFCB9F42)
                                    : const Color(0xFF040404),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFFCB9F42)
                                      : const Color(0xFF040404),
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                purity,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFFCB9F42),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Gold Rate per gram
                    Text('Gold rate per gram', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _goldRateController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('6500'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Gold Valuation Amount
                    Text('Gold valuation amount', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _goldValuationController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('00'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Gold Image — Capture
                    Text('Gold Image', style: _labelStyle()),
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
                            Image.asset('assets/Capture.png',
                                width: 26, height: 26,
                                fit: BoxFit.contain,
                                color: Colors.white),
                            SizedBox(width: screenWidth * 0.025),
                            const Text('Capture Image',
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

                    SizedBox(height: screenHeight * 0.012),

                    // Add Ornament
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
                            Image.asset('assets/Add.png',
                                width: 26, height: 26,
                                fit: BoxFit.contain,
                                color: Colors.white),
                            SizedBox(width: screenWidth * 0.025),
                            const Text('Add Ornament',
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
                              builder: (_) => const LoanInformationScreen(),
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