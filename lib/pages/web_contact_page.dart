import 'package:material_ui/material_ui.dart';
import '../app_colors.dart';
import '../widgets/web_frame.dart';
import '../widgets/web_title.dart';

class WebContactPage extends StatefulWidget {
  const WebContactPage({super.key});

  @override
  State<WebContactPage> createState() => _WebContactPageState();
}

class _WebContactPageState extends State<WebContactPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final messageController = TextEditingController();

  String thankYou = "";

  // Validate input fields
  String? validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  @override
  void dispose() {
    nameController.dispose();
    messageController.dispose();
    super.dispose();
  }

  // Demo only: shows a thank you text, nothing is sent
  void sendMessage() {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      thankYou = "Thank you, ${nameController.text}. This is a demo, so no message was sent.";
    });
  }

  InputDecoration buildDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: webGrey),
      alignLabelWithHint: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WebFrame(
      selected: "Contact",
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 14, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WebTitle(
              darkText: "Contact",
              brownText: "Us",
              smallText: "Ask a question about a home",
            ),
            const SizedBox(height: 24),
            Container(
              width: 520,
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: buildDecoration("Your Name"),
                      validator: validateInput,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: messageController,
                      maxLines: 5,
                      decoration: buildDecoration("Your Message"),
                      validator: validateInput,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: 180,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: charcoal,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: sendMessage,
                        child: const Text("Send Message"),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(thankYou, style: const TextStyle(fontSize: 13, color: brown)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
