import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:classico/usermodal.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MessagePage extends StatefulWidget {
  final ListModel user;
  MessagePage({required this.user});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {

  TextEditingController msgController = TextEditingController();
  bool isTyping = false;

  String myId = "";
  late String roomId;

  @override
  void initState() {
    super.initState();
    loadMyId();
    msgController.addListener(() {
      setState(() {
        isTyping = msgController.text.trim().isNotEmpty;
      });
    });
  }

  Future<void> loadMyId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    myId = prefs.getString("myId") ?? "";

    print("LOGIN USER ID = $myId");

    roomId = getRoomId(myId, widget.user.id.toString());
    print("ROOM ID = $roomId");
    setState(() {});
  }

  String getRoomId(String u1, String u2) {
    List<String> ids = [u1.toString(), u2.toString()];
    ids.sort();
    return "${ids[0]}-${ids[1]}";
  }

  Future<void> sendMsg() async {
    if (msgController.text.isEmpty) return;
    String text = msgController.text.trim();
    await FirebaseFirestore.instance.collection("chats").doc(roomId)
        .set({
      "users": [myId, widget.user.id],
      "lastMessage": text,
      "lastSenderId": myId,
      "time": FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    await FirebaseFirestore.instance.collection("chats").doc(roomId).collection("messages").add({
      "senderId": myId,
      "receiverId": widget.user.id,
      "message": text,
      "time": FieldValue.serverTimestamp(),
    });
    msgController.clear();
  }

  @override
  Widget build(BuildContext context) {

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: h * 0.10,
            padding: EdgeInsets.only(
                top: h * 0.04,
                left: w * 0.028,
                right: w * 0.027),
            color: Colors.white,
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(IconlyBold.arrow_left, size: h * 0.030)),
                SizedBox(width: w * 0.030),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.pinkAccent.withAlpha(40),
                  child: Icon(IconlyBold.profile, color: Colors.pink),
                ),
                SizedBox(width: w * 0.020),
                Text(widget.user.name, style: TextStyle(fontSize: w * 0.035, fontFamily: 'Poppins', fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Icon(IconlyLight.call),
                SizedBox(width: w * 0.033),
                Icon(IconlyLight.video),
                SizedBox(width: w * 0.033),
                Icon(Icons.more_vert),
              ],
            ),
          ),
          Expanded(
            child: myId.isEmpty
                ? Center(child: CircularProgressIndicator())
                : StreamBuilder(
              stream: FirebaseFirestore.instance.collection("chats").doc(roomId).collection("messages").orderBy("time").snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Text(
                      "No messages yet",
                      style: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Poppins'),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    var data = snapshot.data!.docs[index];
                    bool isMe = data['senderId'] == myId;
                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.all(8),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.deepPurple : Colors.grey.shade300,
                          borderRadius:
                          BorderRadius.circular(15),
                        ),
                        child: Text(
                          data['message'],
                          style: TextStyle(
                            color: isMe ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                bottom: h * 0.0140,
                right: w * 0.040,
                left: w * 0.027),
            child: TextField(
              controller: msgController,
              decoration: InputDecoration(
                hintText: "Send message...",
                filled: true,
                fillColor: Colors.grey.shade200,
                contentPadding:
                EdgeInsets.symmetric(vertical: h * 0.0120),
                border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
                ),
                prefixIcon: Padding(
                padding: EdgeInsets.only(left: w * 0.016),
                  child: Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [
                        Color(0xff7A3DF0),
                        Color(0xff2C235E),
                      ]),
                    ),
                    child: Icon(IconlyLight.camera, color: Colors.white),
                  ),
                ),
                prefixIconConstraints: BoxConstraints(
                  minWidth: w * 0.140,
                  minHeight: h * 0.04,
                ),
                suffixIcon: isTyping
                    ? GestureDetector(
                  onTap: sendMsg,
                  child: Container(
                   margin: EdgeInsets.only(right: 8),
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xff7A3DF0),
                          Color(0xff2C235E),
                        ],
                      ),
                    ),
                    child: Icon(
                        IconlyBold.send,
                        color: Colors.white,
                        size: 20),
                  ),
                )
                    : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(IconlyLight.voice, color: Colors.deepPurple),
                    SizedBox(width: w * 0.026),
                    Icon(IconlyLight.image, color: Colors.deepPurple),
                    SizedBox(width: w * 0.026),
                    Icon(IconlyLight.video, color: Colors.deepPurple),
                    SizedBox(width: w * 0.026),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
