import 'package:flutter/material.dart';
import 'package:swiftchat/widgets/custom_floating_button.dart';

class StatusView extends StatefulWidget {
  const StatusView({super.key});

  @override
  State<StatusView> createState() => _StatusViewState();
}

class _StatusViewState extends State<StatusView> {
  // recent updates list
  List recentUpdates = [
    {
      "img":
          "https://images.pexels.com/photos/3408744/pexels-photo-3408744.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Noor Zahra",
      "time": "1:15 PM",
    },
    {
      "img":
          "https://images.pexels.com/photos/34950/pexels-photo.jpg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Olivia Wright",
      "time": "3:40 PM",
    },
    {
      "img":
          "https://images.pexels.com/photos/208739/pexels-photo-208739.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Daniel Carter",
      "time": "10:20 AM",
    },
    {
      "img":
          "https://images.pexels.com/photos/462118/pexels-photo-462118.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Laila Fernandez",
      "time": "6:55 PM",
    },
  ];

  /// Viewed Updates list
  List viewedUpdates = [
    {
      "img":
          "https://images.pexels.com/photos/414886/pexels-photo-414886.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Yusuf Karim",
      "time": "Yesterday",
    },
    {
      "img":
          "https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Zara Collins",
      "time": "Yesterday",
    },

    {
      "img":
          "https://images.pexels.com/photos/374870/pexels-photo-374870.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Hamza",
      "time": "9:05 AM",
    },
  ];

  /// Channels list
  List channels = [
    {
      "img":
          "https://images.pexels.com/photos/18105/pexels-photo.jpg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Tech News",
      "followers": "484K followers",
    },
    {
      "img":
          "https://images.pexels.com/photos/1639562/pexels-photo-1639562.jpeg",
      "name": "Foodies Hub",
      "followers": "83K followers",
    },
    {
      "img":
          "https://images.pexels.com/photos/325185/pexels-photo-325185.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
      "name": "Travel World",
      "followers": "209K followers",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121212),
      appBar: AppBar(
        backgroundColor: Color(0xff121212),
        title: Text("Updates", style: TextStyle(color: Colors.white)),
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
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "Status",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            ListTile(
              leading: Stack(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      "https://images.pexels.com/photos/1130626/pexels-photo-1130626.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
                    ),
                    radius: 20,
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Icon(
                      Icons.add_circle,
                      color: Colors.green[800],
                      size: 22,
                    ),
                  ),
                ],
              ),
              title: Text("Add status", style: TextStyle(color: Colors.white)),
              subtitle: Text("Disappears after 24 hours"),
            ),

            //recent updates
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "Recent updates",
                style: TextStyle(color: Colors.white38),
              ),
            ),

            ListView.builder(
              itemCount: recentUpdates.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        recentUpdates[index]["img"],
                      ),
                      radius: 20,
                    ),
                  ),
                  title: Text(
                    recentUpdates[index]["name"],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(recentUpdates[index]["time"]),
                );
              },
            ),

            // viewed updates
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "Viewed updates",
                style: TextStyle(color: Colors.white38),
              ),
            ),

            ListView.builder(
              itemCount: viewedUpdates.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey, width: 2),
                    ),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        viewedUpdates[index]["img"],
                      ),
                      radius: 20,
                    ),
                  ),
                  title: Text(
                    viewedUpdates[index]["name"],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(viewedUpdates[index]["time"]),
                );
              },
            ),

            ListTile(
              title: Text("Channels", style: TextStyle(color: Colors.white)),
              subtitle: Text(
                "Stay updated on topics that matter to you.Find channels to follow below",
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 15, top: 20),
              child: Text(
                "Find channels to follow",
                style: TextStyle(color: Colors.white38),
              ),
            ),

            // channels
            ListView.builder(
              itemCount: channels.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(channels[index]["img"]),
                    radius: 20,
                  ),
                  title: Text(
                    channels[index]["name"],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(channels[index]["followers"]),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(5, 30),
                      backgroundColor: Colors.green[800],
                    ),
                    onPressed: () {},
                    child: Text(
                      "Follow",
                      style: TextStyle(
                        color: Colors.lightGreen[300],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: Colors.white30),
                  backgroundColor: Color(0xff121212),
                ),
                onPressed: () {},
                child: Text(
                  "Explore more",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: customFloatingButton(Icons.add_a_photo),
    );
  }
}
