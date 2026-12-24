// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountAzureFilesAuthenticationActiveDirectory({
  /// Specifies the domain GUID.
  required final pulumi.Input<String> domainGuid,

  /// Specifies the primary domain that the AD DNS server is authoritative for.
  required final pulumi.Input<String> domainName,

  /// Specifies the security identifier (SID). This is required when `directoryType` is set to `AD`.
  final pulumi.Input<String?>? domainSid,

  /// Specifies the Active Directory forest. This is required when `directoryType` is set to `AD`.
  final pulumi.Input<String?>? forestName,

  /// Specifies the NetBIOS domain name. This is required when `directoryType` is set to `AD`.
  final pulumi.Input<String?>? netbiosDomainName,

  /// Specifies the security identifier (SID) for Azure Storage. This is required when `directoryType` is set to `AD`.
  final pulumi.Input<String?>? storageSid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainGuid': domainGuid,
      'domainName': domainName,
      'domainSid': ?domainSid,
      'forestName': ?forestName,
      'netbiosDomainName': ?netbiosDomainName,
      'storageSid': ?storageSid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      netbiosDomainName: pulumi.decodeOptionalInput(
        map['netbiosDomainName'],
        pulumi.decodeString,
      ),
      storageSid: pulumi.decodeOptionalInput(
        map['storageSid'],
        pulumi.decodeString,
      ),
    );
  }
}
