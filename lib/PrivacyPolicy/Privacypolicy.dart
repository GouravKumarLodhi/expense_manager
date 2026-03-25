import 'package:flutter/material.dart';


class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  int _selectedCard = 0;

  final List<Map<String, dynamic>> _policySections = [
    {
      'title': 'Introduction',
      'icon': Icons.info_outline,
      'color': Color(0xFF2563EB),
      'gradient': LinearGradient(
        colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
      ),
      'content': '''
We value your trust and are committed to protecting your privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our trading platform and related services.

Our platform provides financial trading services including but not limited to stock trading, options trading, and investment advisory services. We understand the sensitivity of financial data and implement highest security standards to protect your information.

By using our services, you agree to the collection and use of information in accordance with this policy. We may update this policy from time to time, and we will notify you of any changes by posting the new policy on this page.

Key Principles:
• We collect only necessary information to provide our services
• Your data is encrypted and stored securely
• We never sell your personal information to third parties
• You have control over your data and can request deletion
• We comply with all applicable data protection laws

We encourage you to read this policy carefully to understand our practices regarding your personal data and how we will treat it.
      ''',
      'bulletPoints': [
        'Transparent data practices',
        'Highest security standards',
        'No selling of personal data',
        'Full user control',
        'Regulatory compliance'
      ],
    },
    {
      'title': 'Data Collection',
      'icon': Icons.data_usage,
      'color': Color(0xFF10B981),
      'gradient': LinearGradient(
        colors: [Color(0xFF10B981), Color(0xFF34D399)],
      ),
      'content': '''
We collect various types of information to provide and improve our services:

Personal Information:
• Full name, date of birth, and gender
• Contact details (email, phone number, address)
• PAN card and Aadhar card details for KYC
• Signature and identity verification documents
• Bank account details and payment information

Trading Information:
• Trading account details and transaction history
• Investment portfolio and holdings
• Trading patterns and strategies
• Profit/loss statements and tax documents
• Risk profile and investment preferences

Technical Information:
• Device information (IP address, browser type, operating system)
• Log data and usage patterns
• Cookies and similar tracking technologies
• Location data (with your consent)
• Session duration and activity timestamps

Communication Data:
• Customer support interactions
• Feedback and survey responses
• Email communications
• Chat transcripts
• Call recordings (with consent)

We collect this information through:
• Direct input during registration and KYC
• Automatic collection via platform usage
• Third-party verification services
• Banking and financial partners
• Analytics and monitoring tools
      ''',
      'bulletPoints': [
        'Personal identification data',
        'Trading and financial information',
        'Technical and device data',
        'Communication records',
        'Automatic data collection'
      ],
    },
    {
      'title': 'Use of Collected Data',
      'icon': Icons.analytics_outlined,
      'color': Color(0xFFF59E0B),
      'gradient': LinearGradient(
        colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
      ),
      'content': '''
We use the collected data for various legitimate business purposes:

Service Provision:
• Process your trades and transactions
• Manage your trading accounts
• Execute your investment instructions
• Provide customer support and assistance
• Send account notifications and alerts

Compliance and Security:
• Verify your identity (KYC compliance)
• Prevent fraud and unauthorized access
• Detect and investigate suspicious activities
• Comply with regulatory requirements (SEBI, RBI)
• Maintain audit trails and transaction records

Service Improvement:
• Analyze platform usage to enhance features
• Personalize your trading experience
• Develop new products and services
• Improve platform performance and reliability
• Conduct market research and analysis

Communication:
• Send important updates about your account
• Provide trading insights and recommendations
• Share educational content and resources
• Notify about new features and services
• Respond to your queries and feedback

Legal Obligations:
• Comply with tax reporting requirements
• Respond to legal requests and court orders
• Enforce our terms of service
• Protect our rights and property
• Prevent financial crimes and money laundering

Data Retention:
• We retain your data as long as your account is active
• Some data may be retained longer for legal compliance
• You can request data deletion after account closure
• Anonymized data may be kept for analytical purposes
      ''',
      'bulletPoints': [
        'Trade execution and account management',
        'KYC compliance and fraud prevention',
        'Platform enhancement and personalization',
        'Legal and regulatory requirements',
        'Communication and support'
      ],
    },
    {
      'title': 'User Rights',
      'icon': Icons.verified_user_outlined,
      'color': Color(0xFF8B5CF6),
      'gradient': LinearGradient(
        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
      ),
      'content': '''
As a user of our platform, you have the following rights regarding your personal data:

Right to Access:
You have the right to request a copy of all personal data we hold about you. This includes information about how your data is processed, who it is shared with, and how long it is stored.

Right to Rectification:
If any information we hold about you is inaccurate or incomplete, you have the right to request corrections. You can update most information directly through your account settings.

Right to Erasure (Right to be Forgotten):
You can request deletion of your personal data when:
• The data is no longer necessary for the purposes collected
• You withdraw consent (where consent was the basis for processing)
• You object to processing and there are no overriding legitimate grounds
• The data has been unlawfully processed
• The data must be erased for compliance with legal obligations

Right to Data Portability:
You have the right to receive your personal data in a structured, commonly used, and machine-readable format. You can also request that we transmit this data directly to another controller where technically feasible.

Right to Object:
You can object to processing of your personal data for:
• Direct marketing purposes
• Processing based on legitimate interests
• Processing for scientific or historical research

Right to Restrict Processing:
You can request restriction of processing in certain circumstances, such as when you contest the accuracy of your data or object to processing.

Right to Withdraw Consent:
Where we rely on your consent for processing, you have the right to withdraw that consent at any time. Withdrawal does not affect the lawfulness of processing based on consent before its withdrawal.

How to Exercise Your Rights:
To exercise any of these rights, please contact our Data Protection Officer at privacy@tradingplatform.com. We will respond to your request within 30 days.
      ''',
      'bulletPoints': [
        'Right to Access your data',
        'Right to Rectification',
        'Right to Erasure',
        'Right to Data Portability',
        'Right to Object & Restrict Processing'
      ],
    },
    {
      'title': 'Cookies and Tracking',
      'icon': Icons.cookie_outlined,
      'color': Color(0xFFEC4899),
      'gradient': LinearGradient(
        colors: [Color(0xFFEC4899), Color(0xFFF43F5E)],
      ),
      'content': '''
We use cookies and similar tracking technologies to enhance your experience on our platform:

What Are Cookies?
Cookies are small text files that are stored on your device when you visit our website. They help us remember your preferences and improve your browsing experience.

Types of Cookies We Use:

Essential Cookies:
• Required for the platform to function properly
• Enable basic features like login and account access
• Cannot be disabled as they are necessary for service operation
• Include session cookies that expire when you close your browser

Performance Cookies:
• Collect information about how you use our platform
• Help us understand which pages are visited most often
• Used to improve website performance and user experience
• Aggregate data that does not identify individual users

Functional Cookies:
• Remember your preferences and settings
• Provide enhanced, personalized features
• Remember your language and region preferences
• Store your login status and customization choices

Targeting/Advertising Cookies:
• Used to deliver relevant advertisements to you
• Limit the number of times you see an ad
• Help measure the effectiveness of marketing campaigns
• May be set by third-party advertising partners

Analytics Cookies:
• Google Analytics for traffic analysis
• Track user behavior and engagement
• Help us improve our services
• Anonymized data for reporting

Managing Cookies:
You can control and manage cookies in several ways:
• Browser settings to block or delete cookies
• Third-party tools for cookie management
• Our cookie consent manager (available on first visit)

Please note that disabling certain cookies may affect platform functionality and your user experience.
      ''',
      'bulletPoints': [
        'Essential cookies for platform function',
        'Performance and analytics tracking',
        'Functional and preference cookies',
        'Targeting and advertising cookies',
        'Cookie management options'
      ],
    },
    {
      'title': 'Third-Party Services',
      'icon': Icons.share_outlined,
      'color': Color(0xFF06B6D4),
      'gradient': LinearGradient(
        colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
      ),
      'content': '''
We work with trusted third-party service providers to deliver our services:

Financial Partners:
• Payment gateways and banking partners
• Stock exchanges and clearing houses
• Depository participants
• KYC verification agencies
• Credit rating agencies

Technology Partners:
• Cloud hosting providers (AWS, Google Cloud)
• Data analytics services
• Customer support platforms
• Email and SMS delivery services
• Security monitoring tools

How We Share Data:
We share your information only with third parties who:
• Provide services on our behalf
• Help us operate our business
• Are necessary to process your transactions
• Are required by law or regulation

Third-Party Data Protection:
All third-party service providers are required to:
• Maintain appropriate security measures
• Use data only for specified purposes
• Comply with data protection regulations
• Implement confidentiality agreements
• Notify us of any security incidents

International Data Transfers:
Some third parties may be located outside India. When we transfer your data internationally, we ensure:
• Adequate safeguards are in place
• Compliance with applicable laws
• Standard contractual clauses are used
• Data remains protected

Your Consent:
By using our services, you consent to sharing necessary information with these third-party service providers as required to deliver our services.
      ''',
      'bulletPoints': [
        'Financial and banking partners',
        'Technology and cloud services',
        'Data protection requirements',
        'International data transfers',
        'Limited and controlled sharing'
      ],
    },
    {
      'title': 'Policy Updates',
      'icon': Icons.update_outlined,
      'color': Color(0xFFF97316),
      'gradient': LinearGradient(
        colors: [Color(0xFFF97316), Color(0xFFEA580C)],
      ),
      'content': '''
We regularly review and update our Privacy Policy to ensure it remains current and compliant with applicable laws:

Update Schedule:
• Regular reviews every 6 months
• Immediate updates for legal/regulatory changes
• Updates for new features or services
• Security incident response updates

Notification of Changes:
When we make significant changes to our Privacy Policy, we will notify you through:
• Email notifications to registered email addresses
• In-app notifications and alerts
• Prominent notice on our website
• Updated "Last Updated" date at the top

Types of Changes:

Minor Updates:
• Clarifications and wording improvements
• Correction of errors
• Addition of new contact information
• Formatting and structural changes

Major Updates:
• Changes in data collection practices
• New data usage purposes
• Changes in data sharing arrangements
• Updates to user rights
• New security measures

Your Acceptance:
By continuing to use our platform after updates to the Privacy Policy, you acknowledge and accept the changes. If you do not agree with any changes, you may close your account.

Reviewing Changes:
You can always review the current version of our Privacy Policy on our website. We encourage you to review it periodically to stay informed about how we protect your information.
      ''',
      'bulletPoints': [
        'Regular policy reviews',
        'Email and in-app notifications',
        'Major vs minor updates',
        'User acceptance process',
        'Easy access to current policy'
      ],
    },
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
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
        ),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.grey.shade300, Colors.transparent],
              ),
            ),
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color(0xFF2563EB), const Color(0xFF7C3AED)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.privacy_tip,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your Privacy Matters',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Last updated: March 2024',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'We are committed to protecting your personal information and maintaining your trust. Read our privacy policy to understand how we collect, use, and safeguard your data.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Policy Sections
                const Text(
                  'Privacy Policy Sections',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Click on any card to view detailed information',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 20),

                // All Policy Cards
                ...List.generate(_policySections.length, (index) {
                  return _buildPolicyCard(index);
                }),

                const SizedBox(height: 24),

                // Contact Information - Nextra Infotech
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color(0xFF2563EB), const Color(0xFF7C3AED)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.business, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Contact Information',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            _buildContactDetail(
                              icon: Icons.business_center,
                              title: 'Company Name',
                              value: 'Nextra Infotech Pvt. Ltd.',
                              color: const Color(0xFF2563EB),
                            ),
                            const SizedBox(height: 12),
                            _buildContactDetail(
                              icon: Icons.email,
                              title: 'Email Address',
                              value: 'privacy@nextrainfotech.com',
                              subtitle: 'support@nextrainfotech.com',
                              color: const Color(0xFF10B981),
                            ),
                            const SizedBox(height: 12),
                            _buildContactDetail(
                              icon: Icons.phone,
                              title: 'Phone Numbers',
                              value: '+91 22 1234 5678',
                              subtitle: '+91 98765 43210 (24/7 Support)',
                              color: const Color(0xFFF59E0B),
                            ),
                            const SizedBox(height: 12),
                            _buildContactDetail(
                              icon: Icons.location_on,
                              title: 'Office Address',
                              value: 'Nextra Infotech Pvt. Ltd.',
                              subtitle: '4th Floor, Tech Park, Andheri East, Mumbai - 400093, Maharashtra, India',
                              color: const Color(0xFF8B5CF6),
                            ),
                            const SizedBox(height: 12),
                            _buildContactDetail(
                              icon: Icons.access_time,
                              title: 'Support Hours',
                              value: 'Monday to Friday: 9:00 AM - 6:00 PM IST',
                              subtitle: 'Saturday: 10:00 AM - 2:00 PM IST',
                              color: const Color(0xFFEC4899),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.security, color: Colors.white, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'For data protection and privacy concerns, please contact our Data Protection Officer at dpo@nextrainfotech.com',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Grievance Officer Information
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF3C7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.support_agent, color: Color(0xFFF59E0B), size: 20),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Grievance Officer',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow('Name', 'Mr. Rajesh Sharma'),
                      const SizedBox(height: 8),
                      _buildInfoRow('Designation', 'Compliance Officer & Grievance Redressal'),
                      const SizedBox(height: 8),
                      _buildInfoRow('Email', 'grievance@nextrainfotech.com'),
                      const SizedBox(height: 8),
                      _buildInfoRow('Phone', '+91 22 1234 5678 (Ext: 101)'),
                      const SizedBox(height: 8),
                      _buildInfoRow('Response Time', 'Within 24-48 hours on business days'),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPolicyCard(int index) {
    final section = _policySections[index];
    final isExpanded = _selectedCard == index;

    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 400 + (index * 100)),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, (1 - value) * 30),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                _selectedCard = _selectedCard == index ? -1 : index;
              });
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isExpanded
                      ? section['color'] as Color
                      : Colors.grey.shade200,
                  width: isExpanded ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: section['gradient'] as LinearGradient,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          section['icon'] as IconData,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              section['title'] as String,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Click to ${isExpanded ? 'collapse' : 'expand'}',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey.shade600,
                      ),
                    ],
                  ),

                  // Bullet Points (always visible)
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (section['bulletPoints'] as List<String>).map((point) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: (section['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          point,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: section['color'] as Color,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  // Expanded Content
                  if (isExpanded) ...[
                    const SizedBox(height: 20),
                    Divider(color: Colors.grey.shade200),
                    const SizedBox(height: 20),
                    Text(
                      section['content'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (section['color'] as Color).withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 16,
                            color: section['color'] as Color,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'This information is part of our commitment to transparency and compliance with data protection laws.',
                              style: TextStyle(
                                fontSize: 11,
                                color: (section['color'] as Color),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactDetail({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0F172A),
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
      ],
    );
  }
}