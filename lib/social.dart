import 'dart:convert';
import 'package:classico/chatui.dart';
import 'package:classico/socialpostmodel.dart';
import 'package:classico/storypage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:iconly/iconly.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'customwidget/commentmodal.dart';

class SocialUI extends StatefulWidget {
  @override
  State<SocialUI> createState() => _SocialUIState();
}

class _SocialUIState extends State<SocialUI> {
 TextEditingController searchController = TextEditingController();

  List<PostModel> allPosts = [];
  List<PostModel> filteredPosts = [];

  String myUsername = "";
  bool isProfileLoading = true;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPosts();
    fetchMyProfile();
  }

  void searchPost(String query) {
    if (query.isEmpty) {
      filteredPosts = allPosts;
    } else {
      filteredPosts = allPosts
          .where(
            (post) => post.username.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: h * 0.06,
              left: w * 0.028,
              right: w * 0.040,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: h * 0.04,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey.shade200,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextField(
                      cursorColor: Colors.black,
                      controller: searchController,
                      onChanged: searchPost,
                      decoration: InputDecoration(
                        hintText: "Search for profiles",
                        suffixIconColor: Colors.black,
                        border: InputBorder.none,
                        suffixIcon: Icon(IconlyLight.search, size: 17),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: w * 0.02),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ChatUi()),
                    );
                  },
                  child: Container(
                    height: h * 0.033,
                    width: w * 0.073,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(Icons.message, size: 16),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// STORY
                  Column(
                    children: [
                      SizedBox(height: 10),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => StoryUI()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(left: w * 0.046),
                              height: h * 0.080,
                              width: w * 0.17,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(color: Colors.red),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.red.shade400,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Icon(
                                IconlyBold.profile,
                                color: Colors.pink.shade200,
                                size: h * 0.060,
                              ),
                            ),
                          ),
                          Positioned(
                            top: h * 0.067,
                            right: w * 0.055,
                            child: CircleAvatar(
                              radius: w * 0.029,
                              backgroundColor: Colors.black,
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: h * 0.018,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: h * 0.020),
                      Padding(
                        padding: const EdgeInsets.only(left: 14),
                        child: Text(
                          isProfileLoading ? "" : myUsername,
                          style: TextStyle(
                            fontSize: h * 0.0125,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h * 0.030),

                  /// EXPLORE
                  Padding(
                    padding: EdgeInsets.only(left: w * 0.040),
                    child: Row(
                      children: [
                        Container(
                          height: h * 0.019,
                          width: w * 0.007,
                          color: Colors.pink,
                        ),
                        SizedBox(width: w * 0.015),
                        Text(
                          "Explore Post",
                          style: TextStyle(
                            fontSize: w * 0.034,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                  /// POSTS
                  isLoading
                      ? Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          itemCount: filteredPosts.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final post = filteredPosts[index];
                            return postWidget(w, h, post);
                          },
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// FETCH POSTS
  Future<void> fetchPosts() async {
    ///  GET POSTS
    final postRes = await http.get(Uri.parse("https://noida.fctesting.shop/api/posts/"),
    );
    ///  GET TOTAL COMMENTS
    final commentRes = await http.get(Uri.parse("https://noida.fctesting.shop/api/posts/comments"),
    );
    final postwaKaData = jsonDecode(postRes.body);
    final commentwaKaData = jsonDecode(commentRes.body);
    if (postRes.statusCode == 200 && commentRes.statusCode == 200) {
      allPosts.clear();
      /// loop posts
      for (var post in postwaKaData['posts']) {
        int postId = post['id'];
        int totalComment = 0;
        /// match post_id
        for (var ram in commentwaKaData ['posts']) {
          if (ram['post_id'] == postId) {
            totalComment = ram['total_comments'];
            break;
          }
        }
        PostModel model = PostModel.fromJson(post);
        model.commentsCount = totalComment;
        allPosts.add(model);
      }
      filteredPosts = allPosts;
      setState(() {
        isLoading = false;
      });
    }
  }

  /// PROFILE
  Future<void> fetchMyProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    if (token == null) return;
    final response = await http.get(
      Uri.parse("https://noida.fctesting.shop/api/auth/profile"),
      headers: {"Authorization": "Bearer $token"},
    );
    final data = jsonDecode(response.body);
    if (data["success"] == true) {
      setState(() {
        myUsername = data["user"]["username"];
        isProfileLoading = false;
      });
    }
  }

  Future<void> likePost(int postId) async {await http.post(Uri.parse("https://noida.fctesting.shop/api/posts/$postId/like"),
    );
  }

  Widget postWidget(double w, double h, PostModel post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(width: w * 0.038),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.pinkAccent.withAlpha(60),
              child: Icon(Icons.person, color: Colors.pink),
            ),
            SizedBox(width: w * 0.025),
            Text(
              post.username,
              style: TextStyle(fontSize: h * 0.016, fontFamily: 'Poppins'),
            ),
          ],
        ),
        SizedBox(height: h * 0.0155),
        Container(
          width: double.infinity,
          height: h * 0.40,
          child: Image.network(post.img, fit: BoxFit.cover),
        ),
        SizedBox(height: h * 0.011),
        Padding(
          padding: EdgeInsets.only(left: w * 0.027),
          child: Row(
            children: [
              GestureDetector(
                onTap: () async {
                  if (post.isLiked) {
                    post.likes--;
                    post.isLiked = false;
                  } else {
                    post.likes++;
                    post.isLiked = true;
                    await http.post(Uri.parse("https://noida.fctesting.shop/api/posts/${post.id}/like",
                      ),
                    );
                  }
                  (context as Element).markNeedsBuild();
                },
                child: Icon(
                  Icons.favorite,
                  color: post.isLiked ? Colors.red : Colors.grey.shade400,
                  size: h * 0.023,
                ),
              ),
              SizedBox(width: w * 0.013),
              Text(post.likes.toString()),
              SizedBox(width: w * 0.050),
              GestureDetector(
                onTap: () async {
                  await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (_) => CommentBottomSheet(
                      postId: post.id,
                      myUsername: myUsername,
                    ),
                  );
                  fetchPosts();
                },
                child: Icon(Icons.comment_outlined, size: h * 0.021),
              ),
              SizedBox(width: w * 0.012),
              Text(post.commentsCount.toString()),
            ],
          ),
        ),
        SizedBox(height: h * 0.0125),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.045),
          child: Text(
            post.description,
            style: TextStyle(
              fontSize: h * 0.0125,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
        ),

        SizedBox(height: h * 0.025),
      ],
    );
  }
}

/// COMMENT WALA  SHEET
class CommentBottomSheet extends StatefulWidget {
  final int postId;
  final String myUsername;
  CommentBottomSheet({required this.postId, required this.myUsername});

  @override
  State<CommentBottomSheet> createState() => _CommentBottomSheetState();
}

class _CommentBottomSheetState extends State<CommentBottomSheet> {
  TextEditingController commentController = TextEditingController();

  List<CommentModel> comments = [];
  bool isLoading = true;
  int? expandedCommentId; // reply hide karne ke liye
  String myUsername = "";
  int? replyCommentId;
  String? replyToUser;

  @override
  void initState() {
    super.initState();
    fetchComments();
  }
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: h * 0.55,
        child: Column(
          children: [
            /// DRAG BAR
            Center(
              child: Container(
                margin: EdgeInsets.all(10),
                height: h * 0.004,
                width: w * 0.28,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black,
                ),
              ),
            ),
            /// HEADER
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () {
                      setState(() {
                        replyCommentId = null;
                        expandedCommentId = null;
                        replyToUser = null;
                      });
                      Navigator.pop(context);
                    },
                  ),

                  Text(
                    "Comments",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.comment_outlined, size: w * 0.038),
                ],
              ),
            ),
            Divider(),
            /// COMMENT LIST
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: comments.length,
                      itemBuilder: (context, index) {
                        final com = comments[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// MAIN COMMENT
                            ListTile(
                              leading: CircleAvatar(
                                radius: w * 0.039,
                                backgroundColor: Colors.grey.withOpacity(0.6),
                                child: Icon(Icons.person, color: Colors.pink),
                              ),
                              title: Text(
                                com.username,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: w * 0.030,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: h * 0.006),
                                  Text(
                                    com.comment,
                                    style: TextStyle(
                                      fontSize: w * 0.030,
                                      color: Colors.grey.shade700,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: h * 0.007),

                                  /// ADD REPLY
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        replyCommentId = com.id;
                                        replyToUser = com.username;
                                        expandedCommentId = com.id;
                                        commentController.text = "";
                                        commentController.text = "@${com.username} ";
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        Icon(Icons.message, size: w * 0.026),
                                        SizedBox(width: w * 0.013),
                                        Text(
                                          "Add reply",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: w * 0.026,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Text(
                                com.date,
                                style: TextStyle(
                                  fontSize: w * 0.026,
                                  color: Colors.grey,
                                ),
                              ),
                            ),

                            /// REPLY LIST
                            if (com.replies.isNotEmpty && expandedCommentId == com.id)
                              Padding(
                                padding: EdgeInsets.only(left: w * 0.15),
                                child: Column(
                                  children: com.replies.map((r) {
                                    return Padding(
                                      padding: EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: w * 0.035,
                                            backgroundColor: Colors.grey
                                                .withOpacity(0.5),
                                            child: Icon(
                                              Icons.person,
                                              size: 23,
                                              color: Colors.pink,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  r.sender == widget.myUsername
                                                      ? "You"
                                                      : r.sender,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                Text(
                                                  r.reply,
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    color: Colors.grey.shade700,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
            ),
            /// INPUT BOX
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.030,
                vertical: h * 0.008,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey.withOpacity(0.6),
                    child: Icon(
                      IconlyBold.profile,
                      color: Colors.pink.shade400,
                    ),
                  ),
                  SizedBox(width: w * 0.022),
                  Expanded(
                    child: TextField(
                      key: ValueKey(replyCommentId),
                      controller: commentController,
                      cursorColor: Colors.deepPurple,
                      decoration: InputDecoration(
                        hintText: replyCommentId != null
                            ? "Write reply"
                            : "Enter comment",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Colors.deepPurple,
                            width: 1.5,
                          ),
                        ),

                        contentPadding: EdgeInsets.symmetric(
                          horizontal: h * 0.014,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: w * 0.008),
                  GestureDetector(
                    onTap: () {
                      if (replyCommentId != null) {
                        sendReply();
                      } else {
                        addComment();
                      }
                    },
                    child: Icon(Icons.send, color: Colors.deepPurple),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// FETCH COMMENTS
  Future<void> fetchComments() async {
    final res = await http.get(
      Uri.parse("https://noida.fctesting.shop/api/posts/commentsReply"),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      comments.clear();

      for (var c in data['comments']) {
        if (c['post_id'] == widget.postId) {
          comments.add(CommentModel.fromJson(c));
        }
      }

      setState(() {
        isLoading = false;
      });
    }
  }
  /// FETCH MYPROFILE
  Future<void> fetchMyProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    if (token == null) return;
    final res = await http.get(Uri.parse("https://noida.fctesting.shop/api/auth/profile"),
      headers: {"Authorization": "Bearer $token"},
    );
    final data = jsonDecode(res.body);
    if (data["success"] == true) {
      setState(() {
        myUsername = data["user"]["username"];
      });
    }
  }
  /// ADD COMMENT
  Future<void> addComment() async {
    if (commentController.text.isEmpty) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token")!;
    final res = await http.post(Uri.parse("https://noida.fctesting.shop/api/posts/${widget.postId}/comments",
      ),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"comment": commentController.text}),
    );

    if (res.statusCode == 201) {
      commentController.clear(); // empty

      fetchComments(); // refresh
    }
  }
  /// SEND REPLY
  // Future<void> sendReply() async {
  //   if (commentController.text.isEmpty) return;
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String token = prefs.getString("token")!;
  //
  //   String replyText = commentController.text
  //       .replaceFirst("@$replyToUser", "")
  //       .trim();
  //
  //   final res = await http.post(
  //     Uri.parse(
  //       "https://noida.fctesting.shop/api/posts/comments/$replyCommentId/reply",
  //     ),
  //     headers: {
  //       "Authorization": "Bearer $token",
  //       "Content-Type": "application/json",
  //     },
  //     body: jsonEncode({"reply": replyText}),
  //   );
  //
  //   if (res.statusCode == 201) {
  //     // ✅ CLEAR TEXTFIELD
  //     commentController.clear();
  //
  //     setState(() {
  //       replyCommentId = null;
  //       replyToUser = null;
  //     });
  //
  //     // ✅ INSTANT REFRESH
  //     fetchComments();
  //   }
  // }
  Future<void> sendReply() async {
    if (commentController.text.isEmpty) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token")!;
    String replyText = commentController.text
        .replaceFirst("@$replyToUser", "")
        .trim();
    int currentCommentId = replyCommentId!;
    setState(() {
      commentController.text = ""; // <- force clear
      replyCommentId = null;
      replyToUser = null;
    });
    final res = await http.post(
      Uri.parse(
        "https://noida.fctesting.shop/api/posts/comments/$currentCommentId/reply",
      ),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"reply": replyText}),
    );
    if (res.statusCode == 201) {
      setState(() {
        expandedCommentId = currentCommentId;
      });
      await fetchComments();
    }
  }

}
