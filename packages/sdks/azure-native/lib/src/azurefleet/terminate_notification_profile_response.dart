// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies Terminate Scheduled Event related configurations.
class const TerminateNotificationProfileResponse({
  /// Specifies whether the Terminate Scheduled event is enabled or disabled.
  final pulumi.Input<bool?>? enable,

  /// Configurable length of time a Virtual Machine being deleted will have to
  /// potentially approve the Terminate Scheduled Event before the event is auto
  /// approved (timed out). The configuration must be specified in ISO 8601 format,
  /// the default value is 5 minutes (PT5M)
  final pulumi.Input<String?>? notBeforeTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'notBeforeTimeout': ?notBeforeTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      notBeforeTimeout: pulumi.decodeOptionalInput(
        map['notBeforeTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
