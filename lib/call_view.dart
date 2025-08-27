import 'package:flutter/material.dart';
import 'package:swiftchat/widgets/custom_floating_button.dart';


class CallView extends StatefulWidget {
  const CallView({super.key});

  @override
  State<CallView> createState() => _CallViewState();
}

class _CallViewState extends State<CallView> {
  List call = [
    {
      'name': 'Hana Kim',
      "arrow": Icon(Icons.arrow_outward, size: 15, color: Colors.green),
      "time": "Today,3:27 PM",
      "img":
          "https://images.pexels.com/photos/1468379/pexels-photo-1468379.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.call, color: Colors.white),
    },
    {
      "name": "Laiba Hassan",
      "arrow": Icon(Icons.south_west, size: 15, color: Colors.red),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
    {
      'name': 'Noor Zahra',
      "arrow": Icon(Icons.arrow_outward, size: 15, color: Colors.green),
      "time": "Yesterday,12:47 PM",
      "img":
          "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.call, color: Colors.white),
    },

    {
      'name': 'Elena Garcia',
      "arrow": Icon(Icons.arrow_outward, size: 15, color: Colors.green),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },

    {
      "name": "Zainab Ali",
      "arrow": Icon(Icons.south_west, size: 15, color: Colors.red),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/1382731/pexels-photo-1382731.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
    {
      'name': 'Anaya Siddiqui',
      "arrow": Icon(Icons.arrow_outward, size: 15, color: Colors.green),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/1563356/pexels-photo-1563356.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
    {
      'name': 'Sophia Reed',
      "arrow": Icon(Icons.south_west, size: 15, color: Colors.red),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/774282/pexels-photo-774282.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
    {
      "name": "Maria Yusuf",
      "arrow": Icon(Icons.arrow_outward, size: 15, color: Colors.green),
      "time": "Today,1:16 AM",
      "img":
          "https://images.pexels.com/photos/774095/pexels-photo-774095.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
    {
      'name': 'Rabia Ahmed',
      "arrow": Icon(Icons.south_west, size: 15, color: Colors.red),
      "time": "Today,1:16 AM",
      "img":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQP-L89iYGm5jEXfryjcdUT2Psi4A78ZYqFFA&s",
      "icon": Icon(Icons.videocam_outlined, color: Colors.white),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121212),
      appBar: AppBar(
        backgroundColor: Color(0xff121212),
        title: Text("Calls", style: TextStyle(color: Colors.white)),
        actions: [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Text(
                "Favorites",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Icon(Icons.favorite, color: Colors.black, size: 20),
                  ),
                  SizedBox(width: 10),
                  Text("Add favorite", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Recent",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListView.builder(
              itemCount: call.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(call[index]["img"]),
                    radius: 20,
                  ),
                  title: Text(
                    call[index]["name"],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Row(
                    children: [call[index]["arrow"], Text(call[index]["time"])],
                  ),
                  trailing: call[index]["icon"],
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: customFloatingButton(Icons.add_call),
    );
  }
}
