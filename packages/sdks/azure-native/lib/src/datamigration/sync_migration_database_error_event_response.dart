// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database migration errors for online migration
class const SyncMigrationDatabaseErrorEventResponse({
  /// Event text.
  required final pulumi.Input<String> eventText,

  /// Event type.
  required final pulumi.Input<String> eventTypeString,

  /// String value of timestamp.
  required final pulumi.Input<String> timestampString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventText': eventText,
      'eventTypeString': eventTypeString,
      'timestampString': timestampString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventText: pulumi.decodeInput(map['eventText'], pulumi.decodeString),
      eventTypeString: pulumi.decodeInput(
        map['eventTypeString'],
        pulumi.decodeString,
      ),
      timestampString: pulumi.decodeInput(
        map['timestampString'],
        pulumi.decodeString,
      ),
    );
  }
}
