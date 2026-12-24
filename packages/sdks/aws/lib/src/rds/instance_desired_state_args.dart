// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_desired_state_timeouts.dart';

/// {@template pulumi_rds_instance_desired_state_instance_desired_state_args_doc}
/// The set of arguments for InstanceDesiredState.
/// {@endtemplate}
/// {@macro pulumi_rds_instance_desired_state_instance_desired_state_args_doc}
class const InstanceDesiredStateArgs({
  /// DB Instance Identifier
  required final pulumi.Input<String> identifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configured state of the DB Instance. Valid values are `available` and `stopped`.
  required final pulumi.Input<String> state,
  final pulumi.Input<InstanceDesiredStateTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': identifier,
      'region': ?region,
      'state': state,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDesiredStateTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InstanceDesiredStateTimeouts.fromMap,
      ),
    );
  }
}
