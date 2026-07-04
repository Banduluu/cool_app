import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnteMontemPage extends StatefulWidget {
  final VoidCallback onBackToDashboard;
  final ValueChanged<BuildContext> onSignOut;

  const AnteMontemPage({
    super.key,
    required this.onBackToDashboard,
    required this.onSignOut,
  });

  @override
  State<AnteMontemPage> createState() => _AnteMontemPageState();
}

class _AnteMontemPageState extends State<AnteMontemPage> {
  final _formKey = GlobalKey<FormState>();
  final _ownerCodeController = TextEditingController();
  final _numHeadsController = TextEditingController();
  final _farmNameController = TextEditingController();
  final _originController = TextEditingController();
  final _documentedController = TextEditingController();
  final _remarksController = TextEditingController();

  String? _selectedCategory;
  final List<String> _categories = ['-- Select Category --', 'Cattle', 'Swine', 'Poultry'];

  final user = FirebaseAuth.instance.currentUser;

  @override
  void dispose() {
    _ownerCodeController.dispose();
    _numHeadsController.dispose();
    _farmNameController.dispose();
    _originController.dispose();
    _documentedController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _ownerCodeController.clear();
    _numHeadsController.clear();
    _farmNameController.clear();
    _originController.clear();
    _documentedController.clear();
    _remarksController.clear();
    setState(() => _selectedCategory = null);
  }

  void _saveRecord() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        final uid = user?.uid;
        if (uid == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error: User not authenticated')),
          );
          return;
        }

        await FirebaseFirestore.instance
            .collection('ante_mortem_records')
            .add({
          'ownerCode': _ownerCodeController.text.trim(),
          'numHeads': int.tryParse(_numHeadsController.text) ?? 0,
          'farmName': _farmNameController.text.trim(),
          'origin': _originController.text.trim(),
          'category': _selectedCategory ?? '-- Select Category --',
          'documented': _documentedController.text.trim(),
          'remarks': _remarksController.text.trim(),
          'inspectorId': uid,
          'inspectorName': user?.displayName ?? user?.email ?? 'Unknown',
          'createdAt': FieldValue.serverTimestamp(),
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ante-Mortem record saved successfully')),
          );
          _clearForm();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving record: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!.trim()
        : user?.email ?? 'Inspector';

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            color: const Color(0xFF1E40AF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Welcome, $displayName',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: widget.onBackToDashboard,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Back to Dashboard'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        widget.onSignOut(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(color: Color(0xFF1E40AF)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Form
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 900),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, color: Color(0xFF1E40AF), size: 28),
                            const SizedBox(width: 12),
                            const Text(
                              'Daily Ante-Mortem Record',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 32, thickness: 2, color: Color(0xFF1E40AF)),
                        const SizedBox(height: 24),

                        // Row 1
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                label: 'Owner/Code',
                                hint: 'e.g., OWN001',
                                controller: _ownerCodeController,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildTextField(
                                label: 'No. Of Heads',
                                hint: '0',
                                controller: _numHeadsController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildTextField(
                                label: 'Name of Farm/Farmer',
                                hint: 'e.g., John\'s Farm',
                                controller: _farmNameController,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildTextField(
                                label: 'Origin/Place',
                                hint: 'e.g., Luzon Region',
                                controller: _originController,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Row 2
                        Row(
                          children: [
                            Expanded(
                              child: _buildDropdown(),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildTextField(
                                label: 'Documented Presented',
                                hint: 'e.g., Yes, No, Partial',
                                controller: _documentedController,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Remarks
                        _buildTextField(
                          label: 'Additional Remarks',
                          hint: 'Enter any additional remarks...',
                          controller: _remarksController,
                          maxLines: 5,
                        ),
                        const SizedBox(height: 32),

                        // Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: _clearForm,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 14,
                                ),
                              ),
                              child: const Text(
                                'CLEAR FORM',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            ElevatedButton(
                              onPressed: _saveRecord,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1E40AF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 14,
                                ),
                              ),
                              child: const Text(
                                'SAVE ANTE-MORTEM RECORD',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label *',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFD1D5DB)),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF1E40AF), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'This field is required';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category *',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedCategory,
          items: _categories.map((cat) {
            return DropdownMenuItem(
              value: cat,
              child: Text(cat),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedCategory = value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF1E40AF), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          ),
          validator: (value) {
            if (value == null || value == '-- Select Category --') {
              return 'Please select a category';
            }
            return null;
          },
        ),
      ],
    );
  }
}
