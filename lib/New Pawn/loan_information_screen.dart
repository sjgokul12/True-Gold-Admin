import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'locker_details_screen.dart';

class LoanInformationScreen extends StatefulWidget {
  const LoanInformationScreen({super.key});

  @override
  State<LoanInformationScreen> createState() => _LoanInformationScreenState();
}

class _LoanInformationScreenState extends State<LoanInformationScreen> {
  final TextEditingController _loanAmountController    = TextEditingController();
  final TextEditingController _interestRateController  = TextEditingController();
  final TextEditingController _processingFeeController = TextEditingController();
  String? _selectedDuration;
  String _selectedInterestType = 'Monthly Interest';
  final String _pawnDate  = '06 - 03 - 26';
  final String _dueDate   = '06 - 03 - 26';

  @override
  void dispose() {
    _loanAmountController.dispose();
    _interestRateController.dispose();
    _processingFeeController.dispose();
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
                    _buildStep(3, 'Loan\nDetails', true),
                    _buildLine(),
                    _buildStep(4, 'Locker\nDetails', false),
                    _buildLine(),
                    _buildStep(5, 'Review\nDetails', false),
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
                      'Loan Information',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5009A7),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.022),

                    // Loan amount approved
                    Text('Loan amount approved', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _loanAmountController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('Select ornament type'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Interest rate
                    Text('Interest rate ( % per month )', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _interestRateController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('Select ornament type'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Loan duration
                    Text('Loan duration', style: _labelStyle()),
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
                            _selectedDuration ?? 'Choose Month',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              color: _selectedDuration == null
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

                    // Interest type
                    Text('Interest type', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    Row(
                      children: [

                        // Monthly Interest
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(
                                () => _selectedInterestType = 'Monthly Interest'),
                            child: Container(
                              height: 44,
                              decoration: BoxDecoration(
                                color: _selectedInterestType == 'Monthly Interest'
                                    ? const Color(0xFFCB9F42)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color(0x4D000000),
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Monthly Interest',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedInterestType == 'Monthly Interest'
                                      ? Colors.white
                                      : const Color(0xFF000000),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.033),

                        // EMI
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(
                                () => _selectedInterestType = 'EMI'),
                            child: Container(
                              height: 44,
                              decoration: BoxDecoration(
                                color: _selectedInterestType == 'EMI'
                                    ? const Color(0xFFCB9F42)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color(0x4D000000),
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'EMI',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedInterestType == 'EMI'
                                      ? Colors.white
                                      : const Color(0xFF000000),
                                ),
                              ),
                            ),
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Processing fee
                    Text('Processing fee', style: _labelStyle()),
                    SizedBox(height: screenHeight * 0.008),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: TextField(
                        controller: _processingFeeController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('0'),
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.016),

                    // Pawn Date + Due Date row
                    // w:156, h:44, radius:6, border:1px #00000033
                    Row(
                      children: [

                        // Pawn Date
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Pawn Date *', style: _labelStyle()),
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
                                    Padding(
                                      padding: const EdgeInsets.only(left: 6),
                                      child: Text(
                                        _pawnDate,
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF000000),
                                        ),
                                      ),
                                    ),
                                    Image.asset('assets/Date.png',
                                        width: 26, height: 26,
                                        fit: BoxFit.contain),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.033),

                        // Due Date
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Due Date *', style: _labelStyle()),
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
                                    Padding(
                                      padding: const EdgeInsets.only(left: 6),
                                      child: Text(
                                        _dueDate,
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFFA2A2A2),
                                        ),
                                      ),
                                    ),
                                    Image.asset('assets/Due date.png',
                                        width: 26, height: 26,
                                        fit: BoxFit.contain),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),

                    // Space before Monthly Interest summary
                    SizedBox(height: screenHeight * 0.03),

                    // Summary rectangle — w:329, h:153, radius:8, bg:#EFEFEF
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFEFEF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: screenHeight * 0.022,
                      ),
                      child: Column(
                        children: [

                          // Monthly Interest row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Monthly Interest:',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                              Text('₹0',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                            ],
                          ),

                          SizedBox(height: screenHeight * 0.012),

                          // Total Interest row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Total Interest:',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                              Text('₹0',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                            ],
                          ),

                          SizedBox(height: screenHeight * 0.012),

                          const Divider(color: Color(0xFFCCCCCC), thickness: 1),

                          SizedBox(height: screenHeight * 0.012),

                          // Total Payable row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Total Payable:',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                              Text('₹0',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                )),
                            ],
                          ),

                        ],
                      ),
                    ),

                    // Space before Continue
                    SizedBox(height: screenHeight * 0.04),

                    // Continue
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LockerDetailsScreen(),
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