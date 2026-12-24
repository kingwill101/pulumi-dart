// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'module_error_info_response.dart';

/// Result data returned by getPowerShell72Module.
class const GetPowerShell72ModuleResult({
  /// Gets the activity count of the module.
  final int? activityCount,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets the error info of the module.
  final ModuleErrorInfoResponse? error,

  /// Gets the etag of the resource.
  final String? etag,

  /// Fully qualified resource Id for the resource
  final String? id,

  /// Gets type of module, if its composite or not.
  final bool? isComposite,

  /// Gets the isGlobal flag of the module.
  final bool? isGlobal,

  /// Gets the last modified time.
  final String? lastModifiedTime,

  /// The Azure Region where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets the provisioning state of the module.
  final String? provisioningState,

  /// Gets the size in bytes of the module.
  final double? sizeInBytes,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,

  /// Gets the version of the module.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityCount': ?activityCount,
      'azureApiVersion': ?azureApiVersion,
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
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
