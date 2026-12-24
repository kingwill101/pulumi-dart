// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device.dart';

/// {@template pulumi_testing_v1_device_session_args_doc}
/// The set of arguments for DeviceSession.
/// {@endtemplate}
/// {@macro pulumi_testing_v1_device_session_args_doc}
class const DeviceSessionArgs({
  /// The requested device
  required final pulumi.Input<AndroidDevice> androidDevice,

  /// Optional. If the device is still in use at this time, any connections will be ended and the SessionState will transition from ACTIVE to FINISHED.
  final pulumi.Input<String?>? expireTime,

  /// Optional. Name of the DeviceSession, e.g. "projects/{project_id}/deviceSessions/{session_id}"
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. The amount of time that a device will be initially allocated for. This can eventually be extended with the UpdateDeviceSession RPC. Default: 30 minutes.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidDevice':
          pulumi.Input.mapInputValue<AndroidDevice, Map<String, dynamic>>(
            androidDevice,
            (value) => value.toMap(),
          ),
      'expireTime': ?expireTime,
      'name': ?name,
      'project': ?project,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidDevice: pulumi.decodeObjectInput(
        map['androidDevice'],
        AndroidDevice.fromMap,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
