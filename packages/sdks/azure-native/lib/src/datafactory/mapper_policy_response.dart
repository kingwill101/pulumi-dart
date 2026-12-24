// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_policy_recurrence_response.dart';

/// CDC Policy.
class const MapperPolicyResponse({
  /// Mode of running the CDC: batch vs continuous.
  final pulumi.Input<String?>? mode,

  /// Defines the frequency and interval for running the CDC for batch mode.
  final pulumi.Input<MapperPolicyRecurrenceResponse?>? recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            MapperPolicyRecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        MapperPolicyRecurrenceResponse.fromMap,
      ),
    );
  }
}
