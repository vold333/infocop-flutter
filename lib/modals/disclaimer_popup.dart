import 'package:flutter/material.dart';

void showDisclaimerPopup(BuildContext context) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.indigo[900],
        title: Center(child: const Text('**** WARNING ****', style: TextStyle(fontSize: 24, color: Colors.white))),
        content: const Text(
            'BY ACCESSING AND USING THIS RESTRICTED GOVERNMENT COMPUTER SYSTEM YOU ARE CONSENTING TO SYSTEM MONITORING FOR LAW ENFORCEMENT AND OTHER PURPOSES. ANY UNAUTHORIZED ACCESS OR USE OF THIS DEVICE MAY SUBJECT YOU TO CRIMINAL PROSECUTION AND PENALTIES.', style: TextStyle(color: Colors.white),textAlign: TextAlign.center,),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: const BorderSide(color: Colors.white, width: 1)
                ),
              ),
              child: const Text('I Accept', style: TextStyle(fontSize: 18,color: Colors.white),),
            ),            
          ),
        ],
      ),
    );
  });
}
