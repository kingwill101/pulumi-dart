// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_desired_state_timeouts.dart';

/// Input properties used for looking up and filtering InstanceDesiredState resources.
class const InstanceDesiredStateState({
  /// DB Instance Identifier
  final pulumi.Input<String?>? identifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configured state of the DB Instance. Valid values are `available` and `stopped`.
  final pulumi.Input<String?>? state,
  final pulumi.Input<InstanceDesiredStateTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': ?identifier,
      'region': ?region,
      'state': ?state,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDesiredStateTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InstanceDesiredStateTimeouts.fromMap,
      ),
    );
  }
}
