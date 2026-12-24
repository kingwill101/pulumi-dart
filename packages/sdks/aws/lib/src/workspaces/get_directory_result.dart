// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_active_directory_config.dart';
import 'get_directory_certificate_based_auth_property.dart';
import 'get_directory_saml_property.dart';
import 'get_directory_self_service_permission.dart';
import 'get_directory_workspace_access_property.dart';
import 'get_directory_workspace_creation_property.dart';

/// Result data returned by getDirectory.
class const GetDirectoryResult({
  /// Configuration for Active Directory integration when `workspaceType` is set to `POOLS`.
  final List<GetDirectoryActiveDirectoryConfig>? activeDirectoryConfigs,

  /// Directory alias.
  final String? alias,

  /// Configuration of certificate-based authentication (CBA) integration.
  final List<GetDirectoryCertificateBasedAuthProperty>?
  certificateBasedAuthProperties,

  /// User name for the service account.
  final String? customerUserName,
  final String? directoryId,

  /// Name of the directory.
  final String? directoryName,

  /// Directory type.
  final String? directoryType,

  /// IP addresses of the DNS servers for the directory.
  final List<String>? dnsIpAddresses,

  /// Identifier of the IAM role. This is the role that allows Amazon WorkSpaces to make calls to other services, such as Amazon EC2, on your behalf.
  final String? iamRoleId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Identifiers of the IP access control groups associated with the directory.
  final List<String>? ipGroupIds,
  final String? region,

  /// Registration code for the directory. This is the code that users enter in their Amazon WorkSpaces client application to connect to the directory.
  final String? registrationCode,

  /// Configuration of SAML authentication integration.
  final List<GetDirectorySamlProperty>? samlProperties,

  /// Permissions to enable or disable self-service capabilities.
  final List<GetDirectorySelfServicePermission>? selfServicePermissions,

  /// Identifiers of the subnets where the directory resides.
  final List<String>? subnetIds,

  /// Map of tags assigned to the WorkSpaces directory.
  final Map<String, String>? tags,

  /// Tenancy of the WorkSpaces directory. Valid values are `DEDICATED` or `SHARED`.
  final String? tenancy,

  /// User identity type for the WorkSpaces directory.
  final String? userIdentityType,

  /// Devices and operating systems that users can use to access their WorkSpaces.
  final List<GetDirectoryWorkspaceAccessProperty>? workspaceAccessProperties,

  /// Default properties that are used for creating WorkSpaces.
  final List<GetDirectoryWorkspaceCreationProperty>?
  workspaceCreationProperties,

  /// Description of the WorkSpaces directory when `workspaceType` is set to `POOLS`.
  final String? workspaceDirectoryDescription,

  /// Name of the WorkSpaces directory when `workspaceType` is set to `POOLS`.
  final String? workspaceDirectoryName,

  /// Identifier of the security group that is assigned to new WorkSpaces.
  final String? workspaceSecurityGroupId,

  /// Type of WorkSpaces directory.
  final String? workspaceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfigs': ?switch (activeDirectoryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryActiveDirectoryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'alias': ?alias,
      'certificateBasedAuthProperties':
          ?switch (certificateBasedAuthProperties) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetDirectoryCertificateBasedAuthProperty,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'customerUserName': ?customerUserName,
      'directoryId': ?directoryId,
      'directoryName': ?directoryName,
      'directoryType': ?directoryType,
      'dnsIpAddresses': ?dnsIpAddresses,
      'iamRoleId': ?iamRoleId,
      'id': ?id,
      'ipGroupIds': ?ipGroupIds,
      'region': ?region,
      'registrationCode': ?registrationCode,
      'samlProperties': ?switch (samlProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectorySamlProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfServicePermissions': ?switch (selfServicePermissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectorySelfServicePermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tenancy': ?tenancy,
      'userIdentityType': ?userIdentityType,
      'workspaceAccessProperties': ?switch (workspaceAccessProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryWorkspaceAccessProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workspaceCreationProperties': ?switch (workspaceCreationProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryWorkspaceCreationProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workspaceDirectoryDescription': ?workspaceDirectoryDescription,
      'workspaceDirectoryName': ?workspaceDirectoryName,
      'workspaceSecurityGroupId': ?workspaceSecurityGroupId,
      'workspaceType': ?workspaceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfigs: pulumi.decodeOptional(
        map['activeDirectoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryActiveDirectoryConfig.fromMap,
        ),
      ),
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      certificateBasedAuthProperties: pulumi.decodeOptional(
        map['certificateBasedAuthProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryCertificateBasedAuthProperty.fromMap,
        ),
      ),
      customerUserName: pulumi.decodeOptional(
        map['customerUserName'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptional(
        map['directoryId'],
        pulumi.decodeString,
      ),
      directoryName: pulumi.decodeOptional(
        map['directoryName'],
        pulumi.decodeString,
      ),
      directoryType: pulumi.decodeOptional(
        map['directoryType'],
        pulumi.decodeString,
      ),
      dnsIpAddresses: pulumi.decodeOptional(
        map['dnsIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iamRoleId: pulumi.decodeOptional(map['iamRoleId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipGroupIds: pulumi.decodeOptional(
        map['ipGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registrationCode: pulumi.decodeOptional(
        map['registrationCode'],
        pulumi.decodeString,
      ),
      samlProperties: pulumi.decodeOptional(
        map['samlProperties'],
        (value) =>
            pulumi.decodeObjectList(value, GetDirectorySamlProperty.fromMap),
      ),
      selfServicePermissions: pulumi.decodeOptional(
        map['selfServicePermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectorySelfServicePermission.fromMap,
        ),
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptional(map['tenancy'], pulumi.decodeString),
      userIdentityType: pulumi.decodeOptional(
        map['userIdentityType'],
        pulumi.decodeString,
      ),
      workspaceAccessProperties: pulumi.decodeOptional(
        map['workspaceAccessProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryWorkspaceAccessProperty.fromMap,
        ),
      ),
      workspaceCreationProperties: pulumi.decodeOptional(
        map['workspaceCreationProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryWorkspaceCreationProperty.fromMap,
        ),
      ),
      workspaceDirectoryDescription: pulumi.decodeOptional(
        map['workspaceDirectoryDescription'],
        pulumi.decodeString,
      ),
      workspaceDirectoryName: pulumi.decodeOptional(
        map['workspaceDirectoryName'],
        pulumi.decodeString,
      ),
      workspaceSecurityGroupId: pulumi.decodeOptional(
        map['workspaceSecurityGroupId'],
        pulumi.decodeString,
      ),
      workspaceType: pulumi.decodeOptional(
        map['workspaceType'],
        pulumi.decodeString,
      ),
    );
  }
}
