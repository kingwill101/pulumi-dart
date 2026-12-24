// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAzureTrafficCollector.
class const GetAzureTrafficCollectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Collector Policies for Azure Traffic Collector.
  final List<ResourceReferenceResponse>? collectorPolicies,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the application rule collection resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The virtualHub to which the Azure Traffic Collector belongs.
  final ResourceReferenceResponse? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'collectorPolicies': ?switch (collectorPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualHub': ?virtualHub?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      collectorPolicies: pulumi.decodeOptional(
        map['collectorPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        ResourceReferenceResponse.fromMap,
      ),
    );
  }
}
