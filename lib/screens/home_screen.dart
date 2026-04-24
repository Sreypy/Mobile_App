import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                context.go('/catalog');
              },
              child: const Text("Go to Catalog"),
            ),
            ElevatedButton(
              onPressed: () {
                context.go('/profile');
              },
              child: const Text("Go to Profile"),
            ),
            ElevatedButton(
              onPressed: () {
                context.go('/item/1');
              },
              child: const Text("Open Item Detail"),
            ),
            ElevatedButton(
              onPressed: () async {
                final result = await context.push('/checkout');

                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(result.toString())));
                }
              },
              child: const Text("Go to Checkout"),
            ),
          ],
        ),
      ),
    );
  }
}
