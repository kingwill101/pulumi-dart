// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_container_info.dart';
import 'client_access_right.dart';
import 'refresh_details.dart';
import 'user_access_right.dart';

/// {@template pulumi_databoxedge_share_args_doc}
/// The set of arguments for Share.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_share_args_doc}
class const ShareArgs({
  /// Access protocol to be used by the share.
  required final pulumi.Input<dynamic> accessProtocol,

  /// Azure container mapping for the share.
  final pulumi.Input<AzureContainerInfo?>? azureContainerInfo,

  /// List of IP addresses and corresponding access rights on the share(required for NFS protocol).
  final pulumi.Input<List<ClientAccessRight>?>? clientAccessRights,

  /// Data policy of the share.
  final pulumi.Input<dynamic>? dataPolicy,

  /// Description for the share.
  final pulumi.Input<String?>? description,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Current monitoring status of the share.
  required final pulumi.Input<dynamic> monitoringStatus,

  /// The share name.
  final pulumi.Input<String?>? name,

  /// Details of the refresh job on this share.
  final pulumi.Input<RefreshDetails?>? refreshDetails,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Current status of the share.
  required final pulumi.Input<dynamic> shareStatus,

  /// Mapping of users and corresponding access rights on the share (required for SMB protocol).
  final pulumi.Input<List<UserAccessRight>?>? userAccessRights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessProtocol': accessProtocol,
      'azureContainerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureContainerInfo,
            Map<String, dynamic>
          >(azureContainerInfo, (value) => value.toMap()),
      'clientAccessRights':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClientAccessRight>,
            List<Map<String, dynamic>>
          >(
            clientAccessRights,
            (value) =>
                pulumi.Input.encodeList<
                  ClientAccessRight,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataPolicy': ?dataPolicy,
      'description': ?description,
      'deviceName': deviceName,
      'monitoringStatus': monitoringStatus,
      'name': ?name,
      'refreshDetails':
          ?pulumi.Input.mapOptionalInputValue<
            RefreshDetails,
            Map<String, dynamic>
          >(refreshDetails, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'shareStatus': shareStatus,
      'userAccessRights':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserAccessRight>,
            List<Map<String, dynamic>>
          >(
            userAccessRights,
            (value) =>
                pulumi.Input.encodeList<UserAccessRight, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessProtocol: pulumi.decodeInput(
        map['accessProtocol'],
        (value) => value,
      ),
      azureContainerInfo: pulumi.decodeOptionalObjectInput(
        map['azureContainerInfo'],
        AzureContainerInfo.fromMap,
      ),
      clientAccessRights: pulumi.decodeOptionalInput(
        map['clientAccessRights'],
        (value) => pulumi.decodeObjectList(value, ClientAccessRight.fromMap),
      ),
      dataPolicy: pulumi.decodeOptionalInput(
        map['dataPolicy'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      monitoringStatus: pulumi.decodeInput(
        map['monitoringStatus'],
        (value) => value,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      refreshDetails: pulumi.decodeOptionalObjectInput(
        map['refreshDetails'],
        RefreshDetails.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareStatus: pulumi.decodeInput(map['shareStatus'], (value) => value),
      userAccessRights: pulumi.decodeOptionalInput(
        map['userAccessRights'],
        (value) => pulumi.decodeObjectList(value, UserAccessRight.fromMap),
      ),
    );
  }
}
