// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_component_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStandard.
class const GetStandardResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// category of the standard provided
  final String? category,

  /// List of component objects containing component unique keys (such as assessment keys) to apply to standard scope.  Currently only supports assessment keys.
  final List<StandardComponentPropertiesResponse>? components,

  /// description of the standard
  final String? description,

  /// display name of the standard, equivalent to the standardId
  final String? displayName,

  /// Entity tag is used for comparing two or more entities from the same requested resource.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of the resource
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// standard type (Custom or BuiltIn only currently)
  final String? standardType,

  /// List of all standard supported clouds.
  final List<String>? supportedClouds,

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
      'category': ?category,
      'components': ?switch (components) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StandardComponentPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'standardType': ?standardType,
      'supportedClouds': ?supportedClouds,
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
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      components: pulumi.decodeOptional(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          StandardComponentPropertiesResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      standardType: pulumi.decodeOptional(
        map['standardType'],
        pulumi.decodeString,
      ),
      supportedClouds: pulumi.decodeOptional(
        map['supportedClouds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
