import 'package:flutter/material.dart';
import 'package:swiftchat/widgets/custom_floating_button.dart';


class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  List chats = [
    {
      "img":
          "https://images.pexels.com/photos/1563356/pexels-photo-1563356.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      'name': 'Anaya Siddiqui',
      'msg': 'Can you send me the files?',
      "time": "5:10 PM",
      "circle": CircleAvatar(
        backgroundColor: Colors.green,
        radius: 10,
        child: Text("2"),
      ),
    },

    {
      "img":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQP-L89iYGm5jEXfryjcdUT2Psi4A78ZYqFFA&s",
      'name': 'Rabia Ahmed',
      'msg': 'Hey, how are you?',
      "time": "4:35 PM",
    },

    {
      "img":
          "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      'name': 'Elena Garcia',
      'msg': 'Did you finish the project?',
      "time": "3:25 PM",
      "circle": CircleAvatar(
        backgroundColor: Colors.green,
        radius: 10,
        child: Text("4"),
      ),
    },
    {
      "img":
          "https://images.pexels.com/photos/1468379/pexels-photo-1468379.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      'name': 'Hana Kim',
      'msg': 'I’ll call you in 5 mins.',
      "time": "2:05 PM",
    },
    {
      "img":
          "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      'name': 'Noor Zahra',
      'msg': 'Good morning',
      "time": "8:00 AM",
    },
    {
      "img":
          "https://images.pexels.com/photos/56866/garden-rose-red-pink-56866.jpeg?cs=srgb&dl=pexels-pixabay-56866.jpg&fm=jpg",
      'name': 'Layla Hassan',
      'msg': 'On my way..',
      "time": "Yesterday",
    },
    {
      "img":
          "https://images.pexels.com/photos/774282/pexels-photo-774282.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      'name': 'Sophia Reed',
      'msg': 'See you soon!',
      "time": "Yesterday",
      "circle": CircleAvatar(
        backgroundColor: Colors.green,
        radius: 10,
        child: Text("2"),
      ),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121212),

      appBar: AppBar(
        backgroundColor: Color(0xff121212),
        title: Text(
          "WhatsApp",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(Icons.camera_alt_outlined, color: Colors.white),

          PopupMenuButton(
            color: Color(0xff121212),
            icon: Icon(Icons.more_vert, color: Colors.white),
            itemBuilder:
                (context) => [
                  PopupMenuItem(
                    child: Text(
                      "New group",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "New community",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "New broasdcast",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "Linked devices",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "Starred",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "Read all",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  PopupMenuItem(
                    child: Text(
                      "Settings",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                decoration: InputDecoration(
                  isDense: true,
                  fillColor: Color(0xff1E1E1E),
                  filled: true,
                  prefixIcon: Icon(Icons.search, color: Colors.white30),
                  hintText: "Ask Meta AI or Search",
                  hintStyle: TextStyle(color: Colors.white30),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(200),
                  ),
                ),
              ),
            ),

            ListView.builder(
              itemCount: chats.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(chats[index]["img"]),
                    radius: 20,
                  ),
                  title: Text(
                    chats[index]["name"],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(chats[index]["msg"]),

                  trailing: Column(
                    children: [
                      (chats[index]["circle"] != null)
                          ? Text(
                            chats[index]["time"],
                            style: TextStyle(color: Colors.green),
                          )
                          : Text(chats[index]["time"]),
                      SizedBox(height: 5),
                      if (chats[index]["circle"] != null)
                        chats[index]["circle"],
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      floatingActionButton: customFloatingButton(Icons.add_comment_rounded),
    );
  }
}
