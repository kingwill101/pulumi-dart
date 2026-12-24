// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_resiliency_policy_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDaprComponentResiliencyPolicy.
class const GetDaprComponentResiliencyPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The optional inbound component resiliency policy configuration
  final DaprComponentResiliencyPolicyConfigurationResponse? inboundPolicy,

  /// The name of the resource
  final String? name,

  /// The optional outbound component resiliency policy configuration
  final DaprComponentResiliencyPolicyConfigurationResponse? outboundPolicy,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'inboundPolicy': ?inboundPolicy?.toMap(),
      'name': ?name,
      'outboundPolicy': ?outboundPolicy?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundPolicy: pulumi.decodeNullableObject(
        map['inboundPolicy'],
        DaprComponentResiliencyPolicyConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundPolicy: pulumi.decodeNullableObject(
        map['outboundPolicy'],
        DaprComponentResiliencyPolicyConfigurationResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
