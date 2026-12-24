// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';
import 'module_error_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPython2Package.
class const GetPython2PackageResult({
  /// Gets or sets the activity count of the module.
  final int? activityCount,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the contentLink of the module.
  final ContentLinkResponse? contentLink,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the error info of the module.
  final ModuleErrorInfoResponse? error,

  /// Gets or sets the etag of the resource.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets type of module, if its composite or not.
  final bool? isComposite,

  /// Gets or sets the isGlobal flag of the module.
  final bool? isGlobal,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets or sets the provisioning state of the module.
  final String? provisioningState,

  /// Gets or sets the size in bytes of the module.
  final double? sizeInBytes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets or sets the version of the module.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityCount': ?activityCount,
      'azureApiVersion': ?azureApiVersion,
      'contentLink': ?contentLink?.toMap(),
      'creationTime': ?creationTime,
      'description': ?description,
      'error': ?error?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'isComposite': ?isComposite,
      'isGlobal': ?isGlobal,
      'lastModifiedTime': ?lastModifiedTime,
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
      activityCount: pulumi.decodeOptional(
        map['activityCount'],
        pulumi.decodeInt,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentLink: pulumi.decodeNullableObject(
        map['contentLink'],
        ContentLinkResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        ModuleErrorInfoResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isComposite: pulumi.decodeOptional(map['isComposite'], pulumi.decodeBool),
      isGlobal: pulumi.decodeOptional(map['isGlobal'], pulumi.decodeBool),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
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
