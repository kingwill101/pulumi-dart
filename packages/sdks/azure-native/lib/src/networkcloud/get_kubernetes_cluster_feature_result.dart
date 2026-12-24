// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'string_key_value_pair_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKubernetesClusterFeature.
class const GetKubernetesClusterFeatureResult({
  /// The lifecycle indicator of the feature.
  final String? availabilityLifecycle,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The detailed status of the feature.
  final String? detailedStatus,

  /// The descriptive message for the detailed status of the feature.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The configured options for the feature.
  final List<StringKeyValuePairResponse>? options,

  /// The provisioning state of the Kubernetes cluster feature.
  final String? provisioningState,

  /// The indicator of if the feature is required or optional. Optional features may be deleted by the user, while required features are managed with the kubernetes cluster lifecycle.
  final String? required,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version of the feature.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityLifecycle': ?availabilityLifecycle,
      'azureApiVersion': ?azureApiVersion,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'options': ?switch (options) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StringKeyValuePairResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'required': ?required,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityLifecycle: pulumi.decodeOptional(
        map['availabilityLifecycle'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptional(
        map['options'],
        (value) =>
            pulumi.decodeObjectList(value, StringKeyValuePairResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeOptional(map['required'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
