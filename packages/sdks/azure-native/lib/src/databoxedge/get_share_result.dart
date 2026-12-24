// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_container_info_response.dart';
import 'client_access_right_response.dart';
import 'mount_point_map_response.dart';
import 'refresh_details_response.dart';
import 'system_data_response.dart';
import 'user_access_right_response.dart';

/// Result data returned by getShare.
class const GetShareResult({
  /// Access protocol to be used by the share.
  final String? accessProtocol,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure container mapping for the share.
  final AzureContainerInfoResponse? azureContainerInfo,

  /// List of IP addresses and corresponding access rights on the share(required for NFS protocol).
  final List<ClientAccessRightResponse>? clientAccessRights,

  /// Data policy of the share.
  final String? dataPolicy,

  /// Description for the share.
  final String? description,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Current monitoring status of the share.
  final String? monitoringStatus,

  /// The object name.
  final String? name,

  /// Details of the refresh job on this share.
  final RefreshDetailsResponse? refreshDetails,

  /// Share mount point to the role.
  final List<MountPointMapResponse>? shareMappings,

  /// Current status of the share.
  final String? shareStatus,

  /// Metadata pertaining to creation and last modification of Share
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,

  /// Mapping of users and corresponding access rights on the share (required for SMB protocol).
  final List<UserAccessRightResponse>? userAccessRights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessProtocol': ?accessProtocol,
      'azureApiVersion': ?azureApiVersion,
      'azureContainerInfo': ?azureContainerInfo?.toMap(),
      'clientAccessRights': ?switch (clientAccessRights) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ClientAccessRightResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataPolicy': ?dataPolicy,
      'description': ?description,
      'id': ?id,
      'monitoringStatus': ?monitoringStatus,
      'name': ?name,
      'refreshDetails': ?refreshDetails?.toMap(),
      'shareMappings': ?switch (shareMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<MountPointMapResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'shareStatus': ?shareStatus,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'userAccessRights': ?switch (userAccessRights) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UserAccessRightResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessProtocol: pulumi.decodeOptional(
        map['accessProtocol'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureContainerInfo: pulumi.decodeNullableObject(
        map['azureContainerInfo'],
        AzureContainerInfoResponse.fromMap,
      ),
      clientAccessRights: pulumi.decodeOptional(
        map['clientAccessRights'],
        (value) =>
            pulumi.decodeObjectList(value, ClientAccessRightResponse.fromMap),
      ),
      dataPolicy: pulumi.decodeOptional(map['dataPolicy'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      monitoringStatus: pulumi.decodeOptional(
        map['monitoringStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      refreshDetails: pulumi.decodeNullableObject(
        map['refreshDetails'],
        RefreshDetailsResponse.fromMap,
      ),
      shareMappings: pulumi.decodeOptional(
        map['shareMappings'],
        (value) =>
            pulumi.decodeObjectList(value, MountPointMapResponse.fromMap),
      ),
      shareStatus: pulumi.decodeOptional(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userAccessRights: pulumi.decodeOptional(
        map['userAccessRights'],
        (value) =>
            pulumi.decodeObjectList(value, UserAccessRightResponse.fromMap),
      ),
    );
  }
}
