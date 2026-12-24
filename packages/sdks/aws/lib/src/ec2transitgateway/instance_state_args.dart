// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_instance_state_instance_state_args_doc}
/// The set of arguments for InstanceState.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_instance_state_instance_state_args_doc}
class const InstanceStateArgs({
  /// Whether to request a forced stop when `state` is `stopped`. Otherwise (_i.e._, `state` is `running`), ignored. When an instance is forced to stop, it does not flush file system caches or file system metadata, and you must subsequently perform file system check and repair. Not recommended for Windows instances. Defaults to `false`.
  final pulumi.Input<bool?>? force,

  /// ID of the instance.
  required final pulumi.Input<String> instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the instance. Valid values are `stopped`, `running`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'force': ?force,
      'instanceId': instanceId,
      'region': ?region,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
