import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:mobi_podcast/features/core/app_audio_assets.dart';
import 'package:seekbar/seekbar.dart';

import '../../../shared/mobi_buttons.dart';
import '../../core/app_assets.dart';
import '../../core/app_texts.dart';
import 'package:rxdart/rxdart.dart';

class MediaControlsWidget extends StatefulWidget {
  const MediaControlsWidget({super.key});

  @override
  State<MediaControlsWidget> createState() => _MediaControlsWidgetState();
}

class _MediaControlsWidgetState extends State<MediaControlsWidget> {

  final _player = AudioPlayer();

  final List<AudioSource> _playList = [
    AudioSource.asset(AppAudioAssets.audio1),
    AudioSource.asset(AppAudioAssets.audio2),
    AudioSource.asset(AppAudioAssets.audio3),
    AudioSource.asset(AppAudioAssets.audio4)
  ];

  void _initPlayer() {
    _player.setAudioSources(
      _playList,
      preload: true,
      initialIndex: 1,
      initialPosition: Duration.zero,
      shuffleOrder: DefaultShuffleOrder()
    );
  }

  Stream<PositionData> get _positionDataStream => Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
      _player.positionStream,
      _player.bufferedPositionStream,
      _player.durationStream,
      (position, bufferedPosition, duration) => PositionData(position: position, bufferedPosition: bufferedPosition, duration: duration ?? Duration.zero)
  );

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void dispose() {
    // _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: AppTexts.semibold(
                text: "Don't Do Drugs",
                fontSize: 14.0
              ),
              subtitle: AppTexts.semibold(
                text: "Medikal BYK",
                fontSize: 12.0,
                color: Color(0xEE7F8489)
              ),
              trailing: MobiButtons.flatIconButton(
                onPressed: () => {
                  ///Todo: Pause playing media
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.heartIcon),
                  color: Color(0xEEFFFFFF),
                )
              ),
            ),


            StreamBuilder<PositionData>(
              stream: _positionDataStream,
              builder: (builder, snapshot) {
                final data = snapshot.data;

                return Column(
                  children: [
                    Slider(
                      value: data!.position.inMilliseconds.toDouble(),
                      min: 0.0,
                      max: data.duration.inMilliseconds.toDouble(),
                      padding: EdgeInsets.zero,
                      onChanged: (value) async {
                        ///Todo: Change
                        await _player.seek(Duration(milliseconds: value.toInt()));
                      },
                      activeColor: Color(0xEE058DD9),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTexts.medium(
                          text: "${_player.duration?.inMinutes ?? 0}:${_player.duration?.inSeconds ?? 0}", ///Todo: Replace with music start time
                          color: Colors.white
                        ),

                        AppTexts.medium(
                          text: "${_player.position.inMinutes}:${_player.position.inSeconds}", ///Todo: Replace with music max duration
                          color: Colors.white
                        )
                      ],
                    )
                  ],
                );
              }
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 32.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MobiButtons.iconButton(
                onPressed: () {
                  ///Todo: Shuffle - To be Completed
                  setState(() {
                    if (_player.shuffleModeEnabled) {
                      _player.setShuffleModeEnabled(false);
                    } else {
                      _player.setShuffleModeEnabled(true);
                    }
                  });
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.shuffleMediaIcon),
                  color: _player.shuffleModeEnabled
                      ? Colors.blue
                      : Colors.white,
                  size: 18.0,
                )
              ),

              MobiButtons.iconButton(
                onPressed: () {
                  ///Todo: Previous
                  _player.seekToPrevious();
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.previousMediaIcon),
                  color: Colors.white,
                )
              ),

              MobiButtons.iconButton(
                onPressed: () {
                  ///Todo: Play/Pause
                  setState(() {
                    if (_player.playing) {
                      _player.pause();
                    } else {
                      _player.play();
                    }
                  });
                },
                icon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _player.playing
                      ? ImageIcon(
                    AssetImage(AppAssets.pauseIcon),
                    color: Colors.white,
                    size: 28.0,
                  )
                      : Icon(
                    CupertinoIcons.play,
                    size: 28.0,
                    color: Colors.white,
                  ),
                )
              ),

              MobiButtons.iconButton(
                onPressed: () {
                  ///Todo: Next song
                  _player.seekToNext();
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.nextMediaIcon),
                  color: Colors.white
                )
              ),

              MobiButtons.iconButton(
                onPressed: () {
                  ///Todo: Repeat
                  switch(_player.loopMode) {
                    case LoopMode.off:
                      setState(() {
                        _player.setLoopMode(LoopMode.one);
                      });
                    break;
                    case LoopMode.one:
                      setState(() {
                        _player.setLoopMode(LoopMode.all);
                      });
                    break;
                    case LoopMode.all:
                      setState(() {
                        _player.setLoopMode(LoopMode.off);
                      });
                    break;
                  }
                },
                icon: ImageIcon(
                  AssetImage(AppAssets.repeatMediaIcon),
                  color: _player.loopMode == LoopMode.off
                      ? Colors.white
                      : _player.loopMode == LoopMode.one ? Colors.blue : Colors.red,
                  size: 18.0,
                )
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;

  const PositionData({required this.position, required this.bufferedPosition, required this.duration});
}