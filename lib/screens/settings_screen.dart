import 'package:flutter/material.dart';
import 'package:infocop_flutter/screens/qr_view_example.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _serverController = TextEditingController();
  final _deviceIdController = TextEditingController();
  final _deviceNameController = TextEditingController();
  final _licenseController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _serverController.text = prefs.getString('server_address') ?? '';
      _deviceIdController.text = prefs.getString('device_id') ?? '';
      _deviceNameController.text = prefs.getString('device_name') ?? '';
      _licenseController.text = prefs.getString('license') ?? '';
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('server_address', _serverController.text.trim());
    await prefs.setString('device_id', _deviceIdController.text.trim());
    await prefs.setString('device_name', _deviceNameController.text.trim());
    await prefs.setString('license', _licenseController.text.trim());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved!')),
    );
  }

  void _scanQRCode() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const QRViewExample()),
    );
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _serverController.text = result['SVR'] ?? '';
        _deviceIdController.text = result['DIN'] ?? '';
        _deviceNameController.text = result['DCN'] ?? '';
        _licenseController.text = result['MID'] ?? '';
      });
      _saveSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings',style: TextStyle(color: Colors.blue),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _serverController,
              decoration: const InputDecoration(labelText: 'API Server Address'),
            ),
            TextField(
              controller: _deviceNameController,
              decoration: const InputDecoration(labelText: 'Device Name'),
            ),
            TextField(
              controller: _deviceIdController,
              decoration: const InputDecoration(labelText: 'Device ID'),
            ),   
            TextField(
              controller: _licenseController,
              decoration: const InputDecoration(labelText: 'API License KEY'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner, color: Colors.blue,),
              label: const Text('Scan QR Code',style: TextStyle(color: Colors.blue),),
              onPressed: _scanQRCode,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              child: const Text('Save Settings',style: TextStyle(color: Colors.blue),),
              onPressed: _saveSettings,
            ),
          ],
        ),
      ),
    );
  }
}