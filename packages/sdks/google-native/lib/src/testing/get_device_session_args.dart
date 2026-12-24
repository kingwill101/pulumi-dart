// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testing_v1_get_device_session_args_doc}
/// Arguments for getDeviceSession.
/// {@endtemplate}
/// {@macro pulumi_testing_v1_get_device_session_args_doc}
class const GetDeviceSessionArgs({
  required final pulumi.Input<String> deviceSessionId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceSessionId': deviceSessionId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceSessionId: pulumi.decodeInput(
        map['deviceSessionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
