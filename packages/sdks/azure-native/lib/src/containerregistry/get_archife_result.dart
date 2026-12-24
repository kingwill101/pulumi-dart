// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_package_source_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getArchife.
class const GetArchifeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The package source of the archive.
  final ArchivePackageSourcePropertiesResponse? packageSource,

  /// The provisioning state of the archive at the time the operation was called.
  final String? provisioningState,

  /// The published version of the archive.
  final String? publishedVersion,
  final String? repositoryEndpoint,
  final String? repositoryEndpointPrefix,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'packageSource': ?packageSource?.toMap(),
      'provisioningState': ?provisioningState,
      'publishedVersion': ?publishedVersion,
      'repositoryEndpoint': ?repositoryEndpoint,
      'repositoryEndpointPrefix': ?repositoryEndpointPrefix,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageSource: pulumi.decodeNullableObject(
        map['packageSource'],
        ArchivePackageSourcePropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishedVersion: pulumi.decodeOptional(
        map['publishedVersion'],
        pulumi.decodeString,
      ),
      repositoryEndpoint: pulumi.decodeOptional(
        map['repositoryEndpoint'],
        pulumi.decodeString,
      ),
      repositoryEndpointPrefix: pulumi.decodeOptional(
        map['repositoryEndpointPrefix'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
