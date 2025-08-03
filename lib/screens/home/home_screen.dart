import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safenest_flutter/providers/auth_provider.dart';
import 'package:safenest_flutter/services/locations_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final userProvider = Provider.of<AuthProvider>(
                context,
                listen: false,
              );
              final userId = userProvider.userId;

              if (userId == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('User not logged in')),
                );
                return;
              }

              // ✅ Get current location
              final position = await LocationService.getCurrentLocation();

              // ✅ Now pass both userId and position
              await LocationService.sendLocationToBackend(userId, position);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Location updated successfully!')),
              );
            } on Exception catch (e) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Error: $e')));
            }
          },

          child: const Text("Share My Location"),
        ),
      ),
    );
  }
}
