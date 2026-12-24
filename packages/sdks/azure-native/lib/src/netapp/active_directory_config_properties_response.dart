// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_password_response.dart';

/// Active Directory Configuration properties
class const ActiveDirectoryConfigPropertiesResponse({
  /// Status of the Active Directory
  required final pulumi.Input<String> activeDirectoryStatus,

  /// Users to be added to the Built-in Administrators active directory group. A list of unique usernames without domain specifier
  final pulumi.Input<List<String>?>? administrators,

  /// Users to be added to the Built-in Backup Operator active directory group. A list of unique usernames without domain specifier
  final pulumi.Input<List<String>?>? backupOperators,

  /// An array of DNS server IP addresses(IPv4 only) for the Active Directory
  final pulumi.Input<List<String>?>? dns,

  /// Name of the Active Directory domain
  required final pulumi.Input<String> domain,

  /// The Organizational Unit (OU) within the Windows Active Directory
  final pulumi.Input<String?>? organizationalUnit,

  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,

  /// Access password from Azure KeyVault Secrets to connect Active Directory
  required final pulumi.Input<SecretPasswordResponse> secretPassword,

  /// Domain Users in the Active directory to be given SecurityPrivilege privilege (Needed for SMB Continuously available shares for SQL). A list of unique usernames without domain specifier
  final pulumi.Input<List<String>?>? securityOperators,

  /// The Active Directory site the service will limit Domain Controller discovery to
  final pulumi.Input<String?>? site,

  /// NetBIOS name of the SMB server. This name will be registered as a computer account in the AD and used to mount volumes
  final pulumi.Input<String?>? smbServerName,

  /// A domain user account with permission to create machine accounts
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryStatus': activeDirectoryStatus,
      'administrators': ?administrators,
      'backupOperators': ?backupOperators,
      'dns': ?dns,
      'domain': domain,
      'organizationalUnit': ?organizationalUnit,
      'provisioningState': provisioningState,
      'secretPassword':
          pulumi.Input.mapInputValue<
            SecretPasswordResponse,
            Map<String, dynamic>
          >(secretPassword, (value) => value.toMap()),
      'securityOperators': ?securityOperators,
      'site': ?site,
      'smbServerName': ?smbServerName,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryStatus: pulumi.decodeInput(
        map['activeDirectoryStatus'],
        pulumi.decodeString,
      ),
      administrators: pulumi.decodeOptionalInput(
        map['administrators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupOperators: pulumi.decodeOptionalInput(
        map['backupOperators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dns: pulumi.decodeOptionalInput(
        map['dns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      secretPassword: pulumi.decodeObjectInput(
        map['secretPassword'],
        SecretPasswordResponse.fromMap,
      ),
      securityOperators: pulumi.decodeOptionalInput(
        map['securityOperators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      site: pulumi.decodeOptionalInput(map['site'], pulumi.decodeString),
      smbServerName: pulumi.decodeOptionalInput(
        map['smbServerName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
