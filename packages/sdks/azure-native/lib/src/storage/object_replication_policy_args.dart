// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_replication_policy_properties_metrics.dart';
import 'object_replication_policy_rule.dart';

/// {@template pulumi_storage_object_replication_policy_args_doc}
/// The set of arguments for ObjectReplicationPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_object_replication_policy_args_doc}
class const ObjectReplicationPolicyArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// Required. Destination account name. It should be full resource id if allowCrossTenantReplication set to false.
  required final pulumi.Input<String> destinationAccount,

  /// Optional. The object replication policy metrics feature options.
  final pulumi.Input<ObjectReplicationPolicyPropertiesMetrics?>? metrics,

  /// For the destination account, provide the value 'default'. Configure the policy on the destination account first. For the source account, provide the value of the policy ID that is returned when you download the policy that was defined on the destination account. The policy is downloaded as a JSON file.
  final pulumi.Input<String?>? objectReplicationPolicyId,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The storage account object replication rules.
  final pulumi.Input<List<ObjectReplicationPolicyRule>?>? rules,

  /// Required. Source account name. It should be full resource id if allowCrossTenantReplication set to false.
  required final pulumi.Input<String> sourceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'destinationAccount': destinationAccount,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReplicationPolicyPropertiesMetrics,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
      'objectReplicationPolicyId': ?objectReplicationPolicyId,
      'resourceGroupName': resourceGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectReplicationPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectReplicationPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceAccount': sourceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      destinationAccount: pulumi.decodeInput(
        map['destinationAccount'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        ObjectReplicationPolicyPropertiesMetrics.fromMap,
      ),
      objectReplicationPolicyId: pulumi.decodeOptionalInput(
        map['objectReplicationPolicyId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, ObjectReplicationPolicyRule.fromMap),
      ),
      sourceAccount: pulumi.decodeInput(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
