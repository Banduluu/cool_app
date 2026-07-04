import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MeatModulePage extends StatefulWidget {
  final VoidCallback? onBackToDashboard;
  final ValueChanged<BuildContext>? onSignOut;

  const MeatModulePage({
    super.key,
    this.onBackToDashboard,
    this.onSignOut,
  });

  @override
  State<MeatModulePage> createState() => _MeatModulePageState();
}

class _MeatModulePageState extends State<MeatModulePage> {
  final _formKey = GlobalKey<FormState>();
  final _porkQty = TextEditingController(text: '0');
  final _porkWeight = TextEditingController(text: '0');
  final _beefQty = TextEditingController(text: '0');
  final _beefWeight = TextEditingController(text: '0');
  final _carabeefQty = TextEditingController(text: '0');
  final _carabeefWeight = TextEditingController(text: '0');
  final _entrailsQty = TextEditingController(text: '0');
  final _entrailsWeight = TextEditingController(text: '0');
  final _originController = TextEditingController();
  final _destinationController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _inspectorController = TextEditingController();
  final _ownerController = TextEditingController();
  final _receivedByController = TextEditingController();

  String _formatDate(DateTime dateTime) {
    return '${dateTime.month.toString().padLeft(2, '0')}/${dateTime.day.toString().padLeft(2, '0')}/${dateTime.year}';
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour > 12 ? dateTime.hour - 12 : (dateTime.hour == 0 ? 12 : dateTime.hour);
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  void _setDeviceDateTime() {
    final now = DateTime.now();
    _dateController.text = _formatDate(now);
    _timeController.text = _formatTime(now);
  }

  void _clearForm() {
    _porkQty.text = '0';
    _porkWeight.text = '0';
    _beefQty.text = '0';
    _beefWeight.text = '0';
    _carabeefQty.text = '0';
    _carabeefWeight.text = '0';
    _entrailsQty.text = '0';
    _entrailsWeight.text = '0';
    _originController.clear();
    _destinationController.clear();
    _setDeviceDateTime();
    _inspectorController.clear();
    _ownerController.clear();
    _receivedByController.clear();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _setDeviceDateTime();
  }

  @override
  void dispose() {
    _porkQty.dispose();
    _porkWeight.dispose();
    _beefQty.dispose();
    _beefWeight.dispose();
    _carabeefQty.dispose();
    _carabeefWeight.dispose();
    _entrailsQty.dispose();
    _entrailsWeight.dispose();
    _originController.dispose();
    _destinationController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _inspectorController.dispose();
    _ownerController.dispose();
    _receivedByController.dispose();
    super.dispose();
  }

  Widget _buildMeatRow(String label, IconData icon, TextEditingController qtyController, TextEditingController weightController) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFEE2E2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF991B1B), size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 80,
            child: TextFormField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Qty',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 90,
            child: TextFormField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Kg',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller, {Widget? suffixIcon}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            color: const Color(0xFF1E40AF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Meat Module',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Record detailed meat tracking information for the slaughterhouse.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        if (widget.onBackToDashboard != null) {
                          widget.onBackToDashboard!();
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      label: const Text(
                        'Back to Dashboard',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () async {
                        if (widget.onSignOut != null) {
                          widget.onSignOut!(context);
                        } else {
                          await FirebaseAuth.instance.signOut();
                          Navigator.popUntil(context, (route) => route.isFirst);
                        }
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
                        Row(
                          children: const [
                            Icon(Icons.set_meal, color: Color(0xFF1E40AF), size: 28),
                            SizedBox(width: 12),
                            Text(
                              'Meat Details',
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
                        _buildMeatRow('Pork', Icons.pets, _porkQty, _porkWeight),
                        _buildMeatRow('Beef', Icons.set_meal, _beefQty, _beefWeight),
                        _buildMeatRow('Carabeef', Icons.emoji_food_beverage, _carabeefQty, _carabeefWeight),
                        _buildMeatRow('Entrails', Icons.spa, _entrailsQty, _entrailsWeight),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputField('Point of Origin', _originController),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildInputField('Destination', _destinationController),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputField('Date Issued', _dateController, suffixIcon: const Icon(Icons.calendar_today)),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildInputField('Time Issued', _timeController, suffixIcon: const Icon(Icons.access_time)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputField('Meat Inspector', _inspectorController),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildInputField('Owner / Dealer', _ownerController),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildInputField('Received By', _receivedByController),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _clearForm,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  side: const BorderSide(color: Color(0xFF1E40AF)),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                  foregroundColor: const Color(0xFF1E40AF),
                                ),
                                child: const Text('Clear Form', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1E40AF))),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState?.validate() ?? true) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Record saved.')),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF1E40AF),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                ),
                                child: const Text('Save Record', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Generate QR Code & print action.')),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFBE123C),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                ),
                                child: const Text('Generate QR Code & Print', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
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
}
