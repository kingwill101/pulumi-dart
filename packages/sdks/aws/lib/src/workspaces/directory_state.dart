// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_active_directory_config.dart';
import 'directory_certificate_based_auth_properties.dart';
import 'directory_saml_properties.dart';
import 'directory_self_service_permissions.dart';
import 'directory_workspace_access_properties.dart';
import 'directory_workspace_creation_properties.dart';

/// Input properties used for looking up and filtering Directory resources.
class const DirectoryState({
  /// Configuration for Active Directory integration when `workspaceType` is set to `POOLS`. Defined below.
  final pulumi.Input<DirectoryActiveDirectoryConfig?>? activeDirectoryConfig,

  /// Directory alias.
  final pulumi.Input<String?>? alias,

  /// Configuration of certificate-based authentication (CBA) integration. Requires SAML authentication to be enabled. Defined below.
  final pulumi.Input<DirectoryCertificateBasedAuthProperties?>?
  certificateBasedAuthProperties,

  /// User name for the service account.
  final pulumi.Input<String?>? customerUserName,

  /// Directory identifier for registration in WorkSpaces service.
  final pulumi.Input<String?>? directoryId,

  /// Name of the directory.
  final pulumi.Input<String?>? directoryName,

  /// Directory type.
  final pulumi.Input<String?>? directoryType,

  /// IP addresses of the DNS servers for the directory.
  final pulumi.Input<List<String>?>? dnsIpAddresses,

  /// Identifier of the IAM role. This is the role that allows Amazon WorkSpaces to make calls to other services, such as Amazon EC2, on your behalf.
  final pulumi.Input<String?>? iamRoleId,

  /// Identifiers of the IP access control groups associated with the directory.
  final pulumi.Input<List<String>?>? ipGroupIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Registration code for the directory. This is the code that users enter in their Amazon WorkSpaces client application to connect to the directory.
  final pulumi.Input<String?>? registrationCode,

  /// Configuration of SAML authentication integration. Defined below.
  final pulumi.Input<DirectorySamlProperties?>? samlProperties,

  /// Permissions to enable or disable self-service capabilities when `workspaceType` is set to `PERSONAL`. Defined below.
  final pulumi.Input<DirectorySelfServicePermissions?>? selfServicePermissions,

  /// Identifiers of the subnets where the directory resides.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags assigned to the WorkSpaces directory. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Tenancy of the WorkSpaces directory. Valid values are `DEDICATED` or `SHARED`.
  final pulumi.Input<String?>? tenancy,

  /// User identity type for the WorkSpaces directory. Valid values are `CUSTOMER_MANAGED`, `AWS_DIRECTORY_SERVICE`, `AWS_IAM_IDENTITY_CENTER`.
  final pulumi.Input<String?>? userIdentityType,

  /// Devices and operating systems that users can use to access their WorkSpaces. Defined below.
  final pulumi.Input<DirectoryWorkspaceAccessProperties?>?
  workspaceAccessProperties,

  /// Default properties that are used for creating WorkSpaces. Defined below.
  final pulumi.Input<DirectoryWorkspaceCreationProperties?>?
  workspaceCreationProperties,

  /// Description of the WorkSpaces directory. Required when `workspaceType` is set to `POOLS`.
  final pulumi.Input<String?>? workspaceDirectoryDescription,

  /// Name of the WorkSpaces directory. Required when `workspaceType` is set to `POOLS`.
  final pulumi.Input<String?>? workspaceDirectoryName,

  /// Identifier of the security group that is assigned to new WorkSpaces.
  final pulumi.Input<String?>? workspaceSecurityGroupId,

  /// Type of WorkSpaces directory. Valid values are `PERSONAL` and `POOLS`. Default is `PERSONAL`.
  ///
  /// &gt; **Note:** When `workspaceType` is set to `POOLS`, the `directoryId` is automatically generated and cannot be manually set.
  final pulumi.Input<String?>? workspaceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryActiveDirectoryConfig,
            Map<String, dynamic>
          >(activeDirectoryConfig, (value) => value.toMap()),
      'alias': ?alias,
      'certificateBasedAuthProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryCertificateBasedAuthProperties,
            Map<String, dynamic>
          >(certificateBasedAuthProperties, (value) => value.toMap()),
      'customerUserName': ?customerUserName,
      'directoryId': ?directoryId,
      'directoryName': ?directoryName,
      'directoryType': ?directoryType,
      'dnsIpAddresses': ?dnsIpAddresses,
      'iamRoleId': ?iamRoleId,
      'ipGroupIds': ?ipGroupIds,
      'region': ?region,
      'registrationCode': ?registrationCode,
      'samlProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DirectorySamlProperties,
            Map<String, dynamic>
          >(samlProperties, (value) => value.toMap()),
      'selfServicePermissions':
          ?pulumi.Input.mapOptionalInputValue<
            DirectorySelfServicePermissions,
            Map<String, dynamic>
          >(selfServicePermissions, (value) => value.toMap()),
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenancy': ?tenancy,
      'userIdentityType': ?userIdentityType,
      'workspaceAccessProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryWorkspaceAccessProperties,
            Map<String, dynamic>
          >(workspaceAccessProperties, (value) => value.toMap()),
      'workspaceCreationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryWorkspaceCreationProperties,
            Map<String, dynamic>
          >(workspaceCreationProperties, (value) => value.toMap()),
      'workspaceDirectoryDescription': ?workspaceDirectoryDescription,
      'workspaceDirectoryName': ?workspaceDirectoryName,
      'workspaceSecurityGroupId': ?workspaceSecurityGroupId,
      'workspaceType': ?workspaceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryConfig'],
        DirectoryActiveDirectoryConfig.fromMap,
      ),
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      certificateBasedAuthProperties: pulumi.decodeOptionalObjectInput(
        map['certificateBasedAuthProperties'],
        DirectoryCertificateBasedAuthProperties.fromMap,
      ),
      customerUserName: pulumi.decodeOptionalInput(
        map['customerUserName'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      directoryName: pulumi.decodeOptionalInput(
        map['directoryName'],
        pulumi.decodeString,
      ),
      directoryType: pulumi.decodeOptionalInput(
        map['directoryType'],
        pulumi.decodeString,
      ),
      dnsIpAddresses: pulumi.decodeOptionalInput(
        map['dnsIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iamRoleId: pulumi.decodeOptionalInput(
        map['iamRoleId'],
        pulumi.decodeString,
      ),
      ipGroupIds: pulumi.decodeOptionalInput(
        map['ipGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registrationCode: pulumi.decodeOptionalInput(
        map['registrationCode'],
        pulumi.decodeString,
      ),
      samlProperties: pulumi.decodeOptionalObjectInput(
        map['samlProperties'],
        DirectorySamlProperties.fromMap,
      ),
      selfServicePermissions: pulumi.decodeOptionalObjectInput(
        map['selfServicePermissions'],
        DirectorySelfServicePermissions.fromMap,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], pulumi.decodeString),
      userIdentityType: pulumi.decodeOptionalInput(
        map['userIdentityType'],
        pulumi.decodeString,
      ),
      workspaceAccessProperties: pulumi.decodeOptionalObjectInput(
        map['workspaceAccessProperties'],
        DirectoryWorkspaceAccessProperties.fromMap,
      ),
      workspaceCreationProperties: pulumi.decodeOptionalObjectInput(
        map['workspaceCreationProperties'],
        DirectoryWorkspaceCreationProperties.fromMap,
      ),
      workspaceDirectoryDescription: pulumi.decodeOptionalInput(
        map['workspaceDirectoryDescription'],
        pulumi.decodeString,
      ),
      workspaceDirectoryName: pulumi.decodeOptionalInput(
        map['workspaceDirectoryName'],
        pulumi.decodeString,
      ),
      workspaceSecurityGroupId: pulumi.decodeOptionalInput(
        map['workspaceSecurityGroupId'],
        pulumi.decodeString,
      ),
      workspaceType: pulumi.decodeOptionalInput(
        map['workspaceType'],
        pulumi.decodeString,
      ),
    );
  }
}
