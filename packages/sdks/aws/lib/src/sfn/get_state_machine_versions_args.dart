// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sfn_get_state_machine_versions_get_state_machine_versions_args_doc}
/// Arguments for getStateMachineVersions.
/// {@endtemplate}
/// {@macro pulumi_sfn_get_state_machine_versions_get_state_machine_versions_args_doc}
class const GetStateMachineVersionsArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the State Machine.
  required final pulumi.Input<String> statemachineArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'statemachineArn': statemachineArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statemachineArn: pulumi.decodeInput(
        map['statemachineArn'],
        pulumi.decodeString,
      ),
    );
  }
}
