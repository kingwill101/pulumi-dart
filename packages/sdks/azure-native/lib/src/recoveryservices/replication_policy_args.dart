// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_policy_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_policy_args_doc}
/// The set of arguments for ReplicationPolicy.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_policy_args_doc}
class const ReplicationPolicyArgs({
  /// Replication policy name.
  final pulumi.Input<String?>? policyName,

  /// Policy creation properties.
  final pulumi.Input<CreatePolicyInputProperties?>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': ?policyName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CreatePolicyInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CreatePolicyInputProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
