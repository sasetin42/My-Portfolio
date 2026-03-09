import 'package:flutter/material.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/text.dart';

class JitsiMeetConference extends StatefulWidget {
  const JitsiMeetConference({super.key});

  @override
  State<JitsiMeetConference> createState() => _JitsiMeetConferenceState();
}

class _JitsiMeetConferenceState extends State<JitsiMeetConference> {
  final JitsiMeet jitsiMeet = JitsiMeet();
 


  void joinMeeting() async {
    var options = JitsiMeetConferenceOptions( 
      room: "JanrayRoom",
      configOverrides: {
        "startWithAudioMuted": true,
        "startWithVideoMuted": false,
      },
      featureFlags: { 
        "chat.enabled": true,
        "invite.enabled": false,
      },
      userInfo: JitsiMeetUserInfo(
        displayName: "Ray",
        email: "ray@example.com",
      ),
    );
    appLogger.i('joining metting');

    await jitsiMeet.join(options);
    appLogger.i('finished joining metting');
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: joinMeeting,
          child: const LabelTextUtil(text: 'Join Meeting'),
        ),
      ),
    );
  }
}
