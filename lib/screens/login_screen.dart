import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:infocop_flutter/screens/main_screen.dart';
import 'package:infocop_flutter/screens/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modals/disclaimer_popup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userIdController = TextEditingController();
  final _passwordController = TextEditingController();
  final _pinController = TextEditingController();
  bool _isLoading = false;
  bool _isChecked = false;
  bool _isPasswordVisible = false;
  bool _isPinVisible = false;

  @override
  void initState() {
    super.initState();
    showDisclaimerPopup(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bluebg.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: Colors.white,
                      size: 30,
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ));
                    },
                  ),
                ),
                Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        const SizedBox(height: 20),
                        Image.asset('assets/images/iclogo.png', height: 60),
                        const SizedBox(height: 20),

                        // START of white box with shadow
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 50,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // User ID
                              TextField(
                                controller: _userIdController,
                                style: const TextStyle(color: Colors.white), 
                                decoration:
                                    _inputDecoration(
                                      'User ID',
                                      Icons.person_outline,
                                    ).copyWith(
                                      filled: false,
                                      border: const UnderlineInputBorder(),
                                    ),
                              ),
                              const SizedBox(height: 16),

                              // Password
                              TextField(
                                controller: _passwordController,
                                style: const TextStyle(color: Colors.white), 
                                obscureText: !_isPasswordVisible,
                                decoration:
                                    _inputDecoration(
                                      'Password',
                                      Icons.lock_outline,
                                    ).copyWith(
                                      filled: false,
                                      border: const UnderlineInputBorder(),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _isPasswordVisible
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                        ),
                                        color: Colors.white,
                                        onPressed: () {
                                          setState(() {
                                            _isPasswordVisible =
                                                !_isPasswordVisible;
                                          });
                                        },
                                      ),
                                    ),
                              ),
                              const SizedBox(height: 16),

                              // PIN
                              TextField(
                                controller: _pinController,
                                style: const TextStyle(color: Colors.white), 
                                obscureText: !_isPinVisible,
                                keyboardType: TextInputType.number,
                                decoration:
                                    _inputDecoration(
                                      'Enter your PIN',
                                      Icons.pin,
                                    ).copyWith(
                                      filled: false,
                                      border: const UnderlineInputBorder(),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _isPinVisible
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                        ),
                                        color: Colors.white,
                                        onPressed: () {
                                          setState(() {
                                            _isPinVisible = !_isPinVisible;
                                          });
                                        },
                                      ),
                                    ),
                              ),
                              const SizedBox(height: 16),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: const [
                                  Text(
                                    'If new user, do not enter PIN',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: _isLoading ? null : _handleLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 80,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                    side: const BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: _isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'Login',
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                              const SizedBox(height: 8),

                              Align(
                                alignment: Alignment.center,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 25),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CheckboxTheme(
                              data: CheckboxThemeData(
                                side: const BorderSide(
                                  color: Colors.white,
                                ), // white border
                                fillColor:
                                    WidgetStateProperty.resolveWith<Color>((
                                      states,
                                    ) {
                                      if (states.contains(
                                        MaterialState.selected,
                                      )) {
                                        return Colors.white; // checked fill
                                      }
                                      return Colors
                                          .transparent; // unchecked fill
                                    }),
                                checkColor: WidgetStateProperty.all(
                                  Colors.black,
                                ), // tick color
                              ),
                              child: Checkbox(
                                value: _isChecked,
                                onChanged: (value) {
                                  setState(() {
                                    _isChecked = value!;
                                  });
                                },
                              ),
                            ),
                            Icon(Icons.fingerprint, color: Colors.white),
                            const SizedBox(width: 8),
                            const Text(
                              'Use Fingerprint/Face ID',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white),
      prefixIcon: Icon(icon, color: Colors.white),
    );
  }

  void _handleLogin() async {
    print('[DEBUG] Login button pressed');
    if (_userIdController.text.isEmpty) {
      print('[DEBUG] User ID is empty');
      _showError('Please enter your User ID');
      return;
    }
    if (_passwordController.text.isEmpty) {
      print('[DEBUG] Password is empty');
      _showError('Please enter your password');
      return;
    }
    // PIN is optional for new users, so don't require it
    // if (_pinController.text.isEmpty) {
    //   print('[DEBUG] PIN is empty');
    //   _showError('Please enter your PIN');
    //   return;
    // }

    setState(() => _isLoading = true);
    try {
      print('[DEBUG] Preparing API call...');
      final userId = _userIdController.text.trim();
      final password = _passwordController.text.trim();
      final pin = _pinController.text.trim();
      final prefs = await SharedPreferences.getInstance();
      final serverAddress = prefs.getString('server_address') ?? '';
      final deviceId = prefs.getString('device_id') ?? '';
      final devicename = prefs.getString('device_name') ?? '';
      final license = prefs.getString('license') ?? '';
      // final deviceId = '372';
      // final devicename = 'APPLE1';
      // final license = '{56343K75-KM7A-462C-9AK8-5E23S971693K}';
      final dept = 'DEMO';
      final delSession = 'false';
      // final serverAddress = 'demo.infocopmobile.com';
      final node1 = (100 * (DateTime.now().millisecondsSinceEpoch % 100) / 100)
          .toInt();
      final node2 = (100 * (DateTime.now().millisecondsSinceEpoch % 100) / 100)
          .toInt();
      final url = Uri.parse('https://$serverAddress/api/Login/Verify/');
      final params =
          'EmpID=$userId'
          '&DeviceID=$deviceId'
          '&DeviceCodeName=$devicename'
          '&DeviceName=$devicename'
          '&DeviceIP=192.168.$node1.$node2'
          '&DeviceGUID=$license'
          '&ForceLogin=$delSession'
          '&CurrentPassword=$password'
          '&CurrentPin=$pin'
          '&Dept=$dept'
          '&CallType=1'
          '&ClientAppVersion=1';
      final headers = {
        'api-key': '{56343K75-KM7A-462C-9AK8-5E23S971693K}',
        'dmvApi-key': '{b09eafe2-6d5q-4178-a80d-wq841991f631}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      print('[DEBUG] Sending POST to $url');
      print('[DEBUG] Headers: $headers');
      print('[DEBUG] Params: $params');

      final response = await http.post(url, headers: headers, body: params);

      print('[DEBUG] Response status: ${response.statusCode}');
      print('[DEBUG] Response body: ${response.body}');

      setState(() => _isLoading = false);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('[DEBUG] Decoded response: $data');
        if (data['ErrorMessage'] == null || data['ErrorMessage'] == '') {
          print(
            '[DEBUG] Login successful, session key: ${data['SessionGUID']}',
          );
          final sessionKey = data['SessionGUID'];
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('session_key', sessionKey ?? '');
          if (!mounted) return;
          print('[DEBUG] Navigating to MainScreen');
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => MainScreen()),
          );
        } else {
          print('[DEBUG] Login failed: ${data['ErrorMessage']}');
          _showError(data['ErrorMessage'] ?? 'Login failed.');
        }
      } else {
        print('[DEBUG] Network error: ${response.statusCode}');
        _showError('Network error: ${response.statusCode}');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      print('[DEBUG] Exception: $e');
      _showError('An error occurred: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _userIdController.dispose();
    _passwordController.dispose();
    _pinController.dispose();
    super.dispose();
  }
}
