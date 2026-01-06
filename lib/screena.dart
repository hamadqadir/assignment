import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenA extends StatefulWidget {
  const ScreenA({super.key});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  bool _dialogAlreadyShown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;

    if (extra?['fromScreenB'] == true && !_dialogAlreadyShown) {
      _dialogAlreadyShown = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: Colors.deepOrangeAccent.shade200,
            title: const Text('Congratulations 🎉',style: TextStyle(fontStyle: FontStyle.italic,fontWeight: FontWeight.bold),),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('OK',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
              ),
            ],
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Screen A',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            _dialogAlreadyShown = false;
            context.go('/screenb');
          },
          child: const Text(
            'Go to Screen B',
            style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic),
          ),
        ),
      ),
    );
  }
}
