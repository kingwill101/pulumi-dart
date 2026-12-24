// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountAzureFilesAuthenticationActiveDirectory({
  /// The domain GUID.
  required final pulumi.Input<String> domainGuid,

  /// The primary domain that the AD DNS server is authoritative for.
  required final pulumi.Input<String> domainName,

  /// The domain security identifier.
  required final pulumi.Input<String> domainSid,

  /// The name of the Active Directory forest.
  required final pulumi.Input<String> forestName,

  /// The NetBIOS domain name.
  required final pulumi.Input<String> netbiosDomainName,

  /// The security identifier for Azure Storage.
  required final pulumi.Input<String> storageSid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainGuid': domainGuid,
      'domainName': domainName,
      'domainSid': domainSid,
      'forestName': forestName,
      'netbiosDomainName': netbiosDomainName,
      'storageSid': storageSid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainGuid: pulumi.decodeInput(map['domainGuid'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainSid: pulumi.decodeInput(map['domainSid'], pulumi.decodeString),
      forestName: pulumi.decodeInput(map['forestName'], pulumi.decodeString),
      netbiosDomainName: pulumi.decodeInput(
        map['netbiosDomainName'],
        pulumi.decodeString,
      ),
      storageSid: pulumi.decodeInput(map['storageSid'], pulumi.decodeString),
    );
  }
}
