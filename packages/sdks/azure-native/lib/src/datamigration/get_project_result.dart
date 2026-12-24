// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app_response.dart';
import 'database_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProject.
class const GetProjectResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Field that defines the Azure active directory application info, used to connect to the target Azure resource
  final AzureActiveDirectoryAppResponse? azureAuthenticationInfo,

  /// UTC Date and time when project was created
  final String? creationTime,

  /// List of DatabaseInfo
  final List<DatabaseInfoResponse>? databasesInfo,

  /// HTTP strong entity tag value. This is ignored if submitted.
  final String? etag,
  final String? id,
  final String? location,
  final String? name,

  /// The project's provisioning state
  final String? provisioningState,

  /// Information for connecting to source
  final dynamic sourceConnectionInfo,

  /// Source platform for the project
  final String? sourcePlatform,
  final SystemDataResponse? systemData,
  final Map<String, String>? tags,

  /// Information for connecting to target
  final dynamic targetConnectionInfo,

  /// Target platform for the project
  final String? targetPlatform,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureAuthenticationInfo': ?azureAuthenticationInfo?.toMap(),
      'creationTime': ?creationTime,
      'databasesInfo': ?switch (databasesInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DatabaseInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceConnectionInfo': ?sourceConnectionInfo,
      'sourcePlatform': ?sourcePlatform,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetConnectionInfo': ?targetConnectionInfo,
      'targetPlatform': ?targetPlatform,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureAuthenticationInfo: pulumi.decodeNullableObject(
        map['azureAuthenticationInfo'],
        AzureActiveDirectoryAppResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      databasesInfo: pulumi.decodeOptional(
        map['databasesInfo'],
        (value) => pulumi.decodeObjectList(value, DatabaseInfoResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceConnectionInfo: pulumi.decodeOptional(
        map['sourceConnectionInfo'],
        (value) => value,
      ),
      sourcePlatform: pulumi.decodeOptional(
        map['sourcePlatform'],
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
      targetConnectionInfo: pulumi.decodeOptional(
        map['targetConnectionInfo'],
        (value) => value,
      ),
      targetPlatform: pulumi.decodeOptional(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
