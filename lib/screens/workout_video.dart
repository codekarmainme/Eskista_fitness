import 'package:fitness/widgets/video_list_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';
class WorkoutVideo extends StatefulWidget {
  const WorkoutVideo({super.key,required this.imageURL,required this.title});
  final String title;
  final String imageURL;
  @override
  State<WorkoutVideo> createState() => _WorkoutVideoState();
}

class _WorkoutVideoState extends State<WorkoutVideo> {
  VideoPlayerController controller =
      VideoPlayerController.asset("assets/videos/exe.mp4");
  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset("assets/videos/exe.mp4")
      ..addListener(() => setState(() {}))
      ..setLooping(true)
      ..initialize().then((_) => controller.play());
  }

  @override
  void dispose() {
    controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: controller!=null && controller.value.isInitialized
          ? Column(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => controller.value.isPlaying
                      ? controller.pause()
                      : controller.play(),
                  child: AspectRatio(
                    aspectRatio: controller.value.aspectRatio,
                    child: Stack(
                      children: [
                        AspectRatio(
                            aspectRatio: controller.value.aspectRatio,
                            child: VideoPlayer(controller)),
                        controller.value.isPlaying
                            ? Container()
                            : Container(
                                alignment: Alignment.center,
                                color: Colors.black26,
                                child: const Icon(
                                  Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 60,
                                ),
                              ),
                        Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: VideoProgressIndicator(
                              controller,
                              allowScrubbing: true,
                              colors: const VideoProgressColors(
                                playedColor: Color.fromARGB(255, 27, 22, 63),
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    color:Color.fromARGB(255, 27, 22, 63),
                    child: ListView(
                      children: [
                        VideoListContainer(title:widget.title,imageURL: widget.imageURL,),
                        SizedBox(
                          height: 10,
                        ),
                         VideoListContainer(title: widget.title,imageURL: widget.imageURL,),
                        
                       
                      ],
                    ),
                  ),
                )
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
