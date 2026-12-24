// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_policy_recurrence.dart';

/// CDC Policy.
class const MapperPolicy({
  /// Mode of running the CDC: batch vs continuous.
  final pulumi.Input<String?>? mode,

  /// Defines the frequency and interval for running the CDC for batch mode.
  final pulumi.Input<MapperPolicyRecurrence?>? recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            MapperPolicyRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        MapperPolicyRecurrence.fromMap,
      ),
    );
  }
}
