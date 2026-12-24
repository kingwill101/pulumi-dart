// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getExtension.
class const GetExtensionResult({
  /// Additional Api Properties.
  final Map<String, ApiPropertiesResponse>? additionalApiProperties,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ETag value to implement optimistic concurrency.
  final String? eTag,

  /// Extension api docs link.
  final String? extensionApiDocsLink,

  /// Extension auth link.
  final String? extensionAuthLink,

  /// Extension category. e.g. weather/sensor/satellite.
  final String? extensionCategory,

  /// Extension Id.
  final String? extensionId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Installed extension version.
  final String? installedExtensionVersion,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalApiProperties': ?switch (additionalApiProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ApiPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'extensionApiDocsLink': ?extensionApiDocsLink,
      'extensionAuthLink': ?extensionAuthLink,
      'extensionCategory': ?extensionCategory,
      'extensionId': ?extensionId,
      'id': ?id,
      'installedExtensionVersion': ?installedExtensionVersion,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalApiProperties: pulumi.decodeOptional(
        map['additionalApiProperties'],
        (value) => pulumi.decodeObjectMap(value, ApiPropertiesResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      extensionApiDocsLink: pulumi.decodeOptional(
        map['extensionApiDocsLink'],
        pulumi.decodeString,
      ),
      extensionAuthLink: pulumi.decodeOptional(
        map['extensionAuthLink'],
        pulumi.decodeString,
      ),
      extensionCategory: pulumi.decodeOptional(
        map['extensionCategory'],
        pulumi.decodeString,
      ),
      extensionId: pulumi.decodeOptional(
        map['extensionId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      installedExtensionVersion: pulumi.decodeOptional(
        map['installedExtensionVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
