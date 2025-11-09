import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';
import '../widgets/section_header.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.defaultConfig;
    final contactConfig = config.pages.contact;
    final isMobile = ResponsiveHelper.isMobile(context);
    final padding = ResponsiveHelper.getPadding(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(padding),
              child: AnimationLimiter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 375),
                    childAnimationBuilder: (widget) => ScaleAnimation(
                      child: FadeInAnimation(child: widget),
                    ),
                    children: [
                      SectionHeader(
                        title: contactConfig.title,
                        animation: contactConfig.animation,
                      ),
                      const SizedBox(height: 40),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isMobile) ...[
                            Expanded(
                              flex: 2,
                              child: _buildContactInfo(contactConfig),
                            ),
                            const SizedBox(width: 40),
                          ],
                          Expanded(
                            flex: 3,
                            child: _buildContactForm(contactConfig),
                          ),
                        ],
                      ),
                      if (isMobile) ...[
                        const SizedBox(height: 40),
                        _buildContactInfo(contactConfig),
                      ],
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(ContactPageConfig config) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get In Touch',
            style: ThemeHelper.getHeadingStyle(fontSize: 24),
          ),
          const SizedBox(height: 24),
          _buildInfoItem(Icons.email, 'Email', config.emailTo, () {
            _launchEmail(config.emailTo);
          }),
          const SizedBox(height: 16),
          _buildInfoItem(Icons.phone, 'Phone', '+91 7401540004', () {
            _launchPhone();
          }),
          const SizedBox(height: 16),
          _buildInfoItem(Icons.location_on, 'Location', 'Chennai, Tamil Nadu', () {
            _launchLocation();
          }),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ThemeHelper.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: ThemeHelper.primaryColor, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      color: ThemeHelper.textColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ThemeHelper.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactForm(ContactPageConfig config) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (config.fields.contains('name'))
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
            if (config.fields.contains('name')) const SizedBox(height: 20),
            if (config.fields.contains('email'))
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
            if (config.fields.contains('email')) const SizedBox(height: 20),
            if (config.fields.contains('message'))
              TextFormField(
                controller: _messageController,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: 'Message',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your message';
                  }
                  return null;
                },
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _handleSubmit(config),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThemeHelper.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Send Message'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit(ContactPageConfig config) async {
    if (_formKey.currentState!.validate()) {
      final message = _messageController.text;
      final subject = 'Portfolio Contact from ${_nameController.text}';
      final body = 'Name: ${_nameController.text}\n\nEmail: ${_emailController.text}\n\nMessage:\n$message';
      
      final uri = Uri.parse(
        'mailto:${config.emailTo}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
      );
      
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(config.successMessage),
              backgroundColor: ThemeHelper.primaryColor,
            ),
          );
          _nameController.clear();
          _emailController.clear();
          _messageController.clear();
        }
      }
    }
  }

  void _launchEmail(String email) async {
    final uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _launchPhone() async {
    final uri = Uri.parse('tel:+917401540004');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _launchLocation() async {
    final uri = Uri.parse('https://maps.google.com/?q=Chennai,Tamil Nadu');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

