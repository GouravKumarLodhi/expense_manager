import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KYCPage extends StatefulWidget {
  const KYCPage({super.key});

  @override
  State<KYCPage> createState() => _KYCPageState();
}

class _KYCPageState extends State<KYCPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Form controllers
  final _registeredMobileController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _panController = TextEditingController();
  final _aadharFrontController = TextEditingController();
  final _aadharBackController = TextEditingController();
  final _signatureController = TextEditingController();

  bool _isChecked = false;
  int _currentStep = 0;

  // File paths
  String? _panFilePath;
  String? _aadharFrontPath;
  String? _aadharBackPath;
  String? _signaturePath;
  String? _kycFormPath;

  final List<String> _titles = [
    'Personal Info',
    'Document Upload',
    'KYC Form',
    'Confirmation'
  ];

  final List<IconData> _icons = [
    Icons.person_outline,
    Icons.upload_file_outlined,
    Icons.picture_as_pdf,
    Icons.check_circle_outline,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _registeredMobileController.dispose();
    _fullNameController.dispose();
    _panController.dispose();
    _aadharFrontController.dispose();
    _aadharBackController.dispose();
    _signatureController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.grey.shade50,
              const Color(0xFFF8FAFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF2563EB)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'KYC Verification',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          Text(
                            'Optional - Complete for verified benefits',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.verified_user,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Stepper
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _currentStep = index;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                height: 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  gradient: index <= _currentStep
                                      ? const LinearGradient(
                                    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                                  )
                                      : null,
                                  color: index <= _currentStep ? null : Colors.grey.shade200,
                                ),
                              ),
                              const SizedBox(height: 8),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: index <= _currentStep
                                      ? const LinearGradient(
                                    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                                  )
                                      : null,
                                  color: index <= _currentStep ? null : Colors.grey.shade200,
                                ),
                                child: Center(
                                  child: Icon(
                                    _icons[index],
                                    size: 16,
                                    color: index <= _currentStep ? Colors.white : Colors.grey.shade500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _titles[index],
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: index <= _currentStep
                                      ? const Color(0xFF2563EB)
                                      : Colors.grey.shade400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          if (_currentStep == 0) _buildPersonalInfoStep(),
                          if (_currentStep == 1) _buildDocumentUploadStep(),
                          if (_currentStep == 2) _buildKYCFormStep(),
                          if (_currentStep == 3) _buildConfirmationStep(),

                          const SizedBox(height: 30),

                          // Navigation Buttons
                          Row(
                            children: [
                              if (_currentStep > 0)
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      setState(() {
                                        _currentStep--;
                                      });
                                    },
                                    icon: const Icon(Icons.arrow_back, size: 18),
                                    label: const Text('Back'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFF2563EB),
                                      side: const BorderSide(color: Color(0xFF2563EB)),
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                  ),
                                ),
                              if (_currentStep > 0) const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    if (_currentStep < 3) {
                                      setState(() {
                                        _currentStep++;
                                      });
                                    } else {
                                      _submitKYC();
                                    }
                                  },
                                  icon: Icon(
                                    _currentStep == 3 ? Icons.check : Icons.arrow_forward,
                                    size: 18,
                                  ),
                                  label: Text(
                                    _currentStep == 3 ? 'Submit KYC' : 'Skip & Continue',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2563EB),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // Optional note
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.info_outline, size: 16, color: Colors.grey.shade600),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'All fields are optional. You can skip any step and submit later.',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAnimatedCard(
          child: Column(
            children: [
              _buildOptionalTextField(
                controller: _registeredMobileController,
                label: 'Registered Mobile Number',
                icon: Icons.phone_android_outlined,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                hint: 'Optional - Enter your mobile number',
              ),
              const SizedBox(height: 20),
              _buildOptionalTextField(
                controller: _fullNameController,
                label: 'Full Name (as per PAN)',
                icon: Icons.person_outline,
                hint: 'Optional - Enter your full name',
              ),
              const SizedBox(height: 20),
              _buildOptionalTextField(
                controller: _panController,
                label: 'PAN Card Number',
                icon: Icons.credit_card_outlined,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                  LengthLimitingTextInputFormatter(10),
                ],
                hint: 'Optional - Enter 10-character PAN number',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentUploadStep() {
    return Column(
      children: [
        _buildAnimatedCard(
          child: Column(
            children: [
              _buildOptionalTextField(
                controller: _aadharFrontController,
                label: 'Aadhar Number',
                icon: Icons.credit_card,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)],
                hint: 'Optional - Enter 12-digit Aadhar number',
              ),
              const SizedBox(height: 20),
              _buildOptionalTextField(
                controller: _aadharBackController,
                label: 'Confirm Aadhar Number',
                icon: Icons.verified,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)],
                hint: 'Optional - Re-enter Aadhar number',
              ),
              const SizedBox(height: 20),
              _buildOptionalTextField(
                controller: _signatureController,
                label: 'Signature Name',
                icon: Icons.edit_outlined,
                hint: 'Optional - Enter your signature name',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildAnimatedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Document Upload (Optional)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Upload documents for faster verification',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 16),
              _buildModernFileUpload(
                label: 'PAN Card',
                filePath: _panFilePath,
                onTap: () => _selectFile('pan'),
                icon: Icons.credit_card,
                color: const Color(0xFFF59E0B),
              ),
              const SizedBox(height: 12),
              _buildModernFileUpload(
                label: 'Aadhar Card (Front)',
                filePath: _aadharFrontPath,
                onTap: () => _selectFile('aadhar_front'),
                icon: Icons.credit_card,
                color: const Color(0xFF10B981),
              ),
              const SizedBox(height: 12),
              _buildModernFileUpload(
                label: 'Aadhar Card (Back)',
                filePath: _aadharBackPath,
                onTap: () => _selectFile('aadhar_back'),
                icon: Icons.credit_card,
                color: const Color(0xFF10B981),
              ),
              const SizedBox(height: 12),
              _buildModernFileUpload(
                label: 'Signature',
                filePath: _signaturePath,
                onTap: () => _selectFile('signature'),
                icon: Icons.edit,
                color: const Color(0xFF8B5CF6),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKYCFormStep() {
    return _buildAnimatedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFFEF4444).withOpacity(0.1), const Color(0xFFF59E0B).withOpacity(0.1)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEF4444), Color(0xFFF59E0B)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.picture_as_pdf, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'KYC Form (PDF)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      Text(
                        'Optional - Download, fill and upload',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildGradientButton(
                  onPressed: _downloadKYCForm,
                  icon: Icons.download,
                  label: 'Download Form',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGradientButton(
                  onPressed: _uploadKYCForm,
                  icon: Icons.upload,
                  label: 'Upload Form',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF10B981), Color(0xFF34D399)],
                  ),
                ),
              ),
            ],
          ),
          if (_kycFormPath != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _kycFormPath!,
                      style: const TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildConfirmationStep() {
    return _buildAnimatedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Review Your Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please verify your information before submitting',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailTile(
            icon: Icons.phone_android,
            title: 'Mobile Number',
            value: _registeredMobileController.text.isEmpty ? 'Not provided (Optional)' : _registeredMobileController.text,
            isOptional: _registeredMobileController.text.isEmpty,
          ),
          _buildDetailTile(
            icon: Icons.person,
            title: 'Full Name',
            value: _fullNameController.text.isEmpty ? 'Not provided (Optional)' : _fullNameController.text,
            isOptional: _fullNameController.text.isEmpty,
          ),
          _buildDetailTile(
            icon: Icons.credit_card,
            title: 'PAN Number',
            value: _panController.text.isEmpty ? 'Not provided (Optional)' : _panController.text.toUpperCase(),
            isOptional: _panController.text.isEmpty,
          ),
          _buildDetailTile(
            icon: Icons.credit_card,
            title: 'Aadhar Number',
            value: _aadharFrontController.text.isEmpty
                ? 'Not provided (Optional)'
                : 'XXXX XXXX ${_aadharFrontController.text.substring(_aadharFrontController.text.length - 4)}',
            isOptional: _aadharFrontController.text.isEmpty,
          ),
          _buildDetailTile(
            icon: Icons.edit,
            title: 'Signature Name',
            value: _signatureController.text.isEmpty ? 'Not provided (Optional)' : _signatureController.text,
            isOptional: _signatureController.text.isEmpty,
          ),
          _buildDetailTile(
            icon: Icons.upload_file,
            title: 'Documents',
            value: _getDocumentsStatus(),
            isOptional: _panFilePath == null && _aadharFrontPath == null && _kycFormPath == null,
          ),
          const Divider(height: 24),
          Row(
            children: [
              Checkbox(
                value: _isChecked,
                onChanged: (value) {
                  setState(() {
                    _isChecked = value!;
                  });
                },
                activeColor: const Color(0xFF2563EB),
              ),
              Expanded(
                child: Text(
                  'I confirm that the information provided is true and correct (if any)',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getDocumentsStatus() {
    List<String> docs = [];
    if (_panFilePath != null) docs.add('PAN');
    if (_aadharFrontPath != null) docs.add('Aadhar');
    if (_signaturePath != null) docs.add('Signature');
    if (_kycFormPath != null) docs.add('KYC Form');

    if (docs.isEmpty) return 'Not provided (Optional)';
    return '${docs.length} document(s) uploaded';
  }

  Widget _buildAnimatedCard({required Widget child}) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 500),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, (1 - value) * 20),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: Colors.grey.shade100,
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }

  Widget _buildOptionalTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    String? hint,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
        ),
        prefixIcon: Icon(icon, color: const Color(0xFF2563EB)),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: null, // No validation - all fields optional
    );
  }

  Widget _buildModernFileUpload({
    required String label,
    required String? filePath,
    required VoidCallback onTap,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200, width: 1.5),
          borderRadius: BorderRadius.circular(14),
          color: Colors.grey.shade50,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  Text(
                    filePath ?? 'Optional - Tap to upload',
                    style: TextStyle(
                      fontSize: 10,
                      color: filePath == null ? Colors.grey.shade500 : Colors.green.shade700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.upload_file, size: 18, color: Color(0xFF2563EB)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile({
    required IconData icon,
    required String title,
    required String value,
    bool isOptional = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isOptional ? Colors.grey.shade100 : const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: isOptional ? Colors.grey.shade600 : const Color(0xFF2563EB)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: isOptional ? Colors.grey.shade500 : Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isOptional ? FontWeight.normal : FontWeight.w600,
                    color: isOptional ? Colors.grey.shade600 : const Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required Gradient gradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  void _selectFile(String type) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Upload Document',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Optional - You can skip this',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.camera_alt, color: Color(0xFF2563EB)),
                  ),
                  title: const Text('Take Photo'),
                  onTap: () {
                    Navigator.pop(context);
                    _updateFile(type, 'photo_${type}.jpg');
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.folder, color: Color(0xFF2563EB)),
                  ),
                  title: const Text('Choose from Gallery'),
                  onTap: () {
                    Navigator.pop(context);
                    _updateFile(type, 'gallery_${type}.jpg');
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  void _updateFile(String type, String fileName) {
    setState(() {
      switch (type) {
        case 'pan':
          _panFilePath = fileName;
          break;
        case 'aadhar_front':
          _aadharFrontPath = fileName;
          break;
        case 'aadhar_back':
          _aadharBackPath = fileName;
          break;
        case 'signature':
          _signaturePath = fileName;
          break;
      }
    });
    _showSnackbar('$fileName uploaded (Optional)', const Color(0xFF10B981));
  }

  void _downloadKYCForm() {
    _showSnackbar('Downloading KYC Form...', const Color(0xFF2563EB));
  }

  void _uploadKYCForm() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Upload KYC Form',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Optional - You can skip this',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.camera_alt, color: Color(0xFF10B981)),
                  ),
                  title: const Text('Take Photo'),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() {
                      _kycFormPath = 'kyc_form_photo.jpg';
                    });
                    _showSnackbar('KYC Form uploaded (Optional)', const Color(0xFF10B981));
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.folder, color: Color(0xFF10B981)),
                  ),
                  title: const Text('Choose from Files'),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() {
                      _kycFormPath = 'kyc_form.pdf';
                    });
                    _showSnackbar('KYC Form uploaded (Optional)', const Color(0xFF10B981));
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _submitKYC() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Color(0xFF10B981), size: 28),
            SizedBox(width: 12),
            Text('KYC Information Saved!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your KYC information has been saved successfully.'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _getSubmittedInfoCount(),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF2563EB),
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _getSubmittedInfoCount() {
    int count = 0;
    if (_registeredMobileController.text.isNotEmpty) count++;
    if (_fullNameController.text.isNotEmpty) count++;
    if (_panController.text.isNotEmpty) count++;
    if (_aadharFrontController.text.isNotEmpty) count++;
    if (_signatureController.text.isNotEmpty) count++;
    if (_panFilePath != null) count++;
    if (_aadharFrontPath != null) count++;
    if (_aadharBackPath != null) count++;
    if (_signaturePath != null) count++;
    if (_kycFormPath != null) count++;

    if (count == 0) return 'No information provided. You can complete it later.';
    return '$count field(s) completed. You can update anytime.';
  }
}