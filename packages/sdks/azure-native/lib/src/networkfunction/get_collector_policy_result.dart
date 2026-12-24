// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'emission_policies_properties_format_response.dart';
import 'ingestion_policy_properties_format_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCollectorPolicy.
class const GetCollectorPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Emission policies.
  final List<EmissionPoliciesPropertiesFormatResponse>? emissionPolicies,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Ingestion policies.
  final IngestionPolicyPropertiesFormatResponse? ingestionPolicy,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'emissionPolicies': ?switch (emissionPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EmissionPoliciesPropertiesFormatResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'ingestionPolicy': ?ingestionPolicy?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      emissionPolicies: pulumi.decodeOptional(
        map['emissionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          EmissionPoliciesPropertiesFormatResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingestionPolicy: pulumi.decodeNullableObject(
        map['ingestionPolicy'],
        IngestionPolicyPropertiesFormatResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
