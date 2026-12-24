// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CanaryTimeline({
  /// Date and time the canary was created.
  final pulumi.Input<String?>? created,

  /// Date and time the canary was most recently modified.
  final pulumi.Input<String?>? lastModified,

  /// Date and time that the canary's most recent run started.
  final pulumi.Input<String?>? lastStarted,

  /// Date and time that the canary's most recent run ended.
  final pulumi.Input<String?>? lastStopped,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'lastModified': ?lastModified,
      'lastStarted': ?lastStarted,
      'lastStopped': ?lastStopped,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lastStarted: pulumi.decodeOptionalInput(
        map['lastStarted'],
        pulumi.decodeString,
      ),
      lastStopped: pulumi.decodeOptionalInput(
        map['lastStopped'],
        pulumi.decodeString,
      ),
    );
  }
}
