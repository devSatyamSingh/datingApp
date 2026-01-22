import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'videomodal.dart';
import 'package:iconly/iconly.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {

  late PageController _pageController;
  List<VideoModel> videoList = [];
  List<YoutubePlayerController> ytControllers = [];

  bool isLoading = true;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    fetchVideos();
  }

  void setupControllers() {
    ytControllers.clear();
    for (var item in videoList) {
      String? id =
      YoutubePlayer.convertUrlToId(item.videoUrl);
      ytControllers.add(
        YoutubePlayerController(
          initialVideoId: id!,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            hideControls: true,
            disableDragSeek: true,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    for (var c in ytControllers) {
      c.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: videoList.length,
        onPageChanged: (index) {
          ytControllers[currentIndex].pause();
          setState(() {
            currentIndex = index;
          });
          ytControllers[index].play();
        },
        itemBuilder: (context, index) {
          return Stack(
            children: [
              SizedBox(
                height: ScreenHeight,
                width: ScreenWidth,
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: ScreenWidth* 1.0,
                    height: ScreenHeight*0.690,
                    child: YoutubePlayer(
                      controller: ytControllers[index],
                      onReady: () {
                        if(index == currentIndex){
                          ytControllers[index].play();
                        }
                      },
                    ),
                  ),
                ),
              ),
              Positioned(
                right: ScreenWidth * 0.05,
                bottom: ScreenHeight * 0.13,
                child: Column(
                  children: [
                    Icon(
                      IconlyLight.heart,
                      color: Colors.white,
                      size: ScreenWidth * 0.07,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "3",
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: ScreenHeight * 0.03),
                    Icon(
                      Icons.mode_comment_outlined,
                      color: Colors.white,
                      size: ScreenWidth * 0.06,
                    ),
                    SizedBox(height: ScreenHeight * 0.03),
                    Icon(
                      IconlyBold.send,
                      color: Colors.white,
                      size: ScreenWidth * 0.06,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: ScreenWidth * 0.045,
                bottom: ScreenHeight * 0.03,
                child: Container(
                  height: ScreenHeight * 0.105,
                  width: ScreenWidth * 0.105,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFCBDF3),
                  ),
                  child: Icon(
                    Icons.person,
                    color: Colors.pinkAccent,
                    size: ScreenWidth * 0.085,
                  ),
                ),
              ),
              Positioned(
                left: ScreenWidth * 0.18,
                bottom: ScreenHeight * 0.072,
                child: Text(
                  videoList[index].name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                left: ScreenWidth * 0.08,
                bottom: ScreenHeight * 0.03,
                child: Text(
                  videoList[index].description,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> fetchVideos() async {
    final response = await http.get(Uri.parse("https://noida.fctesting.shop/api/get-videos"),);
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      videoList.clear();
      for (var item in data["videos"]) {
        videoList.add(VideoModel.fromJson(item));
      }
      setupControllers();
      setState(() {
        isLoading = false;
      });
      Future.delayed(const Duration(milliseconds: 500), () {
        ytControllers[0].play();
      });

    } else {
      print("API Failed");
    }
  }
}
