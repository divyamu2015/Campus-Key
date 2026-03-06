import 'package:campus_key/screens/student_screens/chatbot/chatbot.dart';
import 'package:campus_key/screens/student_screens/chatbot/study_chatbot.dart';
import 'package:flutter/material.dart';

class ChatbotDashboard extends StatefulWidget {
  const ChatbotDashboard({super.key,required this.userId});
final int userId;
  @override
  State<ChatbotDashboard> createState() => _ChatbotDashboardState();
}

class _ChatbotDashboardState extends State<ChatbotDashboard> {
int? userId;
   @override
  void initState() {
    
    super.initState();
    userId=widget.userId;
  }
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7f8),

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
       // leading: const Icon(Icons.menu, color: Colors.black),
        centerTitle: true,
        title: const Text(
          "Chatbot Dashboard",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      
      ),

      /// BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TITLE
            const Text(
              "Academic Assistants",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            const Text(
              "Select a specialized AI to help you with your educational journey.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            /// CHATBOT CARDS
            GridView.count(
              crossAxisCount: 1,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              mainAxisSpacing: 16,
              children: [

                /// STUDY CHATBOT
                chatbotCard(
                  icon: Icons.school,
                  title: "Study Chatbot",
                  description:
                      "Your personal academic assistant. Get help with homework and explain complex topics.",
                  buttonText: "Start Studying",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return StudyChatBotScreen(userId: userId!,);
                    },));
                  },
                ),

                /// COLLEGE DETAILS CHATBOT
                chatbotCard(
                  icon: Icons.account_balance,
                  title: "College Details Chatbot",
                  description:
                      "Get instant answers about fees, admission processes and campus facilities.",
                  buttonText: "Ask about College",
                    onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return ChatBotScreen(userId: userId!,);
                    },));
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            
          ],
        ),
      ),

    
    );
  }

  /// CHATBOT CARD
  Widget chatbotCard({
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
     required VoidCallback onTap,  
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        children: [

          /// ICON SECTION
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Center(
              child: CircleAvatar(
                radius: 35,
                backgroundColor: Colors.white,
                child: Icon(icon, size: 40, color: Colors.blue),
              ),
            ),
          ),

          /// TEXT SECTION
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 16),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: const Size(double.infinity, 45),
                  ),
                  onPressed:onTap,
                  icon: const Icon(Icons.auto_stories),
                  label: Text(buttonText),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// DEADLINE ITEM
  Widget deadlineItem(String title, String time, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Text(title),
        const Spacer(),
        Text(time, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}