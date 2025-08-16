import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class ZegoCallPage extends StatelessWidget {
  final String callerId;

  const ZegoCallPage({super.key, required this.callerId});

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: 474677986,
      appSign: '9c4db2b3df6df14533ed2d85baad20c3e37409b69e51cc045108bff6790a665f',
      userID: 'user_${DateTime.now().millisecondsSinceEpoch}', // unique ID
      userName: 'User', // can be dynamic too
      callID: callerId,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
