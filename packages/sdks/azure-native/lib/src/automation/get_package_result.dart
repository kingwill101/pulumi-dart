// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';
import 'package_error_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPackage.
class const GetPackageResult({
  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? allOf,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the contentLink of the Package.
  final ContentLinkResponse? contentLink,

  /// Gets or sets the isGlobal flag of the package.
  final bool? default_,

  /// Gets or sets the error info of the Package.
  final PackageErrorInfoResponse? error,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets or sets the provisioning state of the Package.
  final String? provisioningState,

  /// Gets or sets the size in bytes of the Package.
  final double? sizeInBytes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets or sets the version of the Package.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf': ?allOf?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'contentLink': ?contentLink?.toMap(),
      'default': ?default_,
      'error': ?error?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sizeInBytes': ?sizeInBytes,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeNullableObject(
        map['allOf'],
        SystemDataResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentLink: pulumi.decodeNullableObject(
        map['contentLink'],
        ContentLinkResponse.fromMap,
      ),
      default_: pulumi.decodeOptional(map['default'], pulumi.decodeBool),
      error: pulumi.decodeNullableObject(
        map['error'],
        PackageErrorInfoResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sizeInBytes: pulumi.decodeOptional(
        map['sizeInBytes'],
        pulumi.decodeNumber,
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
