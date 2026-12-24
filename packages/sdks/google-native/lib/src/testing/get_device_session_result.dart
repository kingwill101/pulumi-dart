// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device_response.dart';
import 'session_state_event_response.dart';

/// Result data returned by getDeviceSession.
class const GetDeviceSessionResult({
  /// The timestamp that the session first became ACTIVE.
  final String? activeStartTime,

  /// The requested device
  final AndroidDeviceResponse? androidDevice,

  /// The time that the Session was created.
  final String? createTime,

  /// The title of the DeviceSession to be presented in the UI.
  final String? displayName,

  /// Optional. If the device is still in use at this time, any connections will be ended and the SessionState will transition from ACTIVE to FINISHED.
  final String? expireTime,

  /// The interval of time that this device must be interacted with before it transitions from ACTIVE to TIMEOUT_INACTIVITY.
  final String? inactivityTimeout,

  /// Optional. Name of the DeviceSession, e.g. "projects/{project_id}/deviceSessions/{session_id}"
  final String? name,

  /// Current state of the DeviceSession.
  final String? state,

  /// The historical state transitions of the session_state message including the current session state.
  final List<SessionStateEventResponse>? stateHistories,

  /// Optional. The amount of time that a device will be initially allocated for. This can eventually be extended with the UpdateDeviceSession RPC. Default: 30 minutes.
  final String? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeStartTime': ?activeStartTime,
      'androidDevice': ?androidDevice?.toMap(),
      'createTime': ?createTime,
      'displayName': ?displayName,
      'expireTime': ?expireTime,
      'inactivityTimeout': ?inactivityTimeout,
      'name': ?name,
      'state': ?state,
      'stateHistories': ?switch (stateHistories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SessionStateEventResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeStartTime: pulumi.decodeOptional(
        map['activeStartTime'],
        pulumi.decodeString,
      ),
      androidDevice: pulumi.decodeNullableObject(
        map['androidDevice'],
        AndroidDeviceResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      inactivityTimeout: pulumi.decodeOptional(
        map['inactivityTimeout'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateHistories: pulumi.decodeOptional(
        map['stateHistories'],
        (value) =>
            pulumi.decodeObjectList(value, SessionStateEventResponse.fromMap),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
    );
  }
}
