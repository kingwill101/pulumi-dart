// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'safety_lever_state_state.dart';
import 'safety_lever_state_timeouts.dart';

/// Input properties used for looking up and filtering SafetyLeverState resources.
class const SafetyLeverStateFisState({
  /// ARN of the safety lever.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the safety lever. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<SafetyLeverStateState?>? state,
  final pulumi.Input<SafetyLeverStateTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'region': ?region,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            SafetyLeverStateState,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SafetyLeverStateTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        SafetyLeverStateState.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SafetyLeverStateTimeouts.fromMap,
      ),
    );
  }
}
