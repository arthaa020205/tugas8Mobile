import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:match8/theme_provider.dart';
import 'package:match8/username_provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final usernameProvider = Provider.of<UsernameProvider>(context);

    final TextEditingController nameController =
        TextEditingController(text: usernameProvider.username);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Aplikasi'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // =================== USERNAME ==================
            const Text(
              "Nama Pengguna",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: "Masukkan nama...",
              ),
              onSubmitted: (value) {
                usernameProvider.saveUsername(value);
              },
            ),

            const SizedBox(height: 30),

            // =================== THEME SWITCH ==================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mode Gelap',
                  style: TextStyle(fontSize: 20),
                ),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    themeProvider.toggleTheme(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
