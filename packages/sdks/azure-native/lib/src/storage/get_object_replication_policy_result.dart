// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_replication_policy_properties_response_metrics.dart';
import 'object_replication_policy_rule_response.dart';

/// Result data returned by getObjectReplicationPolicy.
class const GetObjectReplicationPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Required. Destination account name. It should be full resource id if allowCrossTenantReplication set to false.
  final String? destinationAccount,

  /// Indicates when the policy is enabled on the source account.
  final String? enabledTime,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Optional. The object replication policy metrics feature options.
  final ObjectReplicationPolicyPropertiesResponseMetrics? metrics,

  /// The name of the resource
  final String? name,

  /// A unique id for object replication policy.
  final String? policyId,

  /// The storage account object replication rules.
  final List<ObjectReplicationPolicyRuleResponse>? rules,

  /// Required. Source account name. It should be full resource id if allowCrossTenantReplication set to false.
  final String? sourceAccount,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'destinationAccount': ?destinationAccount,
      'enabledTime': ?enabledTime,
      'id': ?id,
      'metrics': ?metrics?.toMap(),
      'name': ?name,
      'policyId': ?policyId,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ObjectReplicationPolicyRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceAccount': ?sourceAccount,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      destinationAccount: pulumi.decodeOptional(
        map['destinationAccount'],
        pulumi.decodeString,
      ),
      enabledTime: pulumi.decodeOptional(
        map['enabledTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metrics: pulumi.decodeNullableObject(
        map['metrics'],
        ObjectReplicationPolicyPropertiesResponseMetrics.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          ObjectReplicationPolicyRuleResponse.fromMap,
        ),
      ),
      sourceAccount: pulumi.decodeOptional(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
