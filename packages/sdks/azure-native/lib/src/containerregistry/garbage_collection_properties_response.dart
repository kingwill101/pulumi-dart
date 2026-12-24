// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The garbage collection properties of the connected registry.
class const GarbageCollectionPropertiesResponse({
  /// Indicates whether garbage collection is enabled for the connected registry.
  final pulumi.Input<bool?>? enabled,

  /// The cron expression indicating the schedule that the connected registry will run garbage collection.
  final pulumi.Input<String?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'schedule': ?schedule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
    );
  }
}
