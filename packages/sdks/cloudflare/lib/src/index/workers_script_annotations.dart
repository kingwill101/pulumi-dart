// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptAnnotations({
  /// Human-readable message about the version. Truncated to 1000 bytes if longer.
  final pulumi.Input<String?>? workersMessage,

  /// User-provided identifier for the version. Maximum 100 bytes.
  final pulumi.Input<String?>? workersTag,

  /// Indicates the trigger that created this version. Server-set value.
  final pulumi.Input<String?>? workersTriggeredBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workersMessage': ?workersMessage,
      'workersTag': ?workersTag,
      'workersTriggeredBy': ?workersTriggeredBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workersMessage: pulumi.decodeOptionalInput(
        map['workersMessage'],
        pulumi.decodeString,
      ),
      workersTag: pulumi.decodeOptionalInput(
        map['workersTag'],
        pulumi.decodeString,
      ),
      workersTriggeredBy: pulumi.decodeOptionalInput(
        map['workersTriggeredBy'],
        pulumi.decodeString,
      ),
    );
  }
}
