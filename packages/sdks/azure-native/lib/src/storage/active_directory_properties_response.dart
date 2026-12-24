// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings properties for Active Directory (AD).
class const ActiveDirectoryPropertiesResponse({
  /// Specifies the Active Directory account type for Azure Storage.
  final pulumi.Input<String?>? accountType,

  /// Specifies the security identifier (SID) for Azure Storage.
  final pulumi.Input<String?>? azureStorageSid,

  /// Specifies the domain GUID.
  required final pulumi.Input<String> domainGuid,

  /// Specifies the primary domain that the AD DNS server is authoritative for.
  required final pulumi.Input<String> domainName,

  /// Specifies the security identifier (SID).
  final pulumi.Input<String?>? domainSid,

  /// Specifies the Active Directory forest to get.
  final pulumi.Input<String?>? forestName,

  /// Specifies the NetBIOS domain name.
  final pulumi.Input<String?>? netBiosDomainName,

  /// Specifies the Active Directory SAMAccountName for Azure Storage.
  final pulumi.Input<String?>? samAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountType': ?accountType,
      'azureStorageSid': ?azureStorageSid,
      'domainGuid': domainGuid,
      'domainName': domainName,
      'domainSid': ?domainSid,
      'forestName': ?forestName,
      'netBiosDomainName': ?netBiosDomainName,
      'samAccountName': ?samAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountType: pulumi.decodeOptionalInput(
        map['accountType'],
        pulumi.decodeString,
      ),
      azureStorageSid: pulumi.decodeOptionalInput(
        map['azureStorageSid'],
        pulumi.decodeString,
      ),
      domainGuid: pulumi.decodeInput(map['domainGuid'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainSid: pulumi.decodeOptionalInput(
        map['domainSid'],
        pulumi.decodeString,
      ),
      forestName: pulumi.decodeOptionalInput(
        map['forestName'],
        pulumi.decodeString,
      ),
      netBiosDomainName: pulumi.decodeOptionalInput(
        map['netBiosDomainName'],
        pulumi.decodeString,
      ),
      samAccountName: pulumi.decodeOptionalInput(
        map['samAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
