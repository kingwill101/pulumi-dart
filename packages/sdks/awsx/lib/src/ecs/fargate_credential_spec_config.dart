// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FargateCredentialSpecConfig({
  /// ARN of the Secrets Manager secret containing `username`, `password`, and `domainName` for an
  /// Active Directory user allowed to retrieve the gMSA password. The secret remains user-managed;
  /// only its metadata is read to discover the encryption key.
  required final pulumi.Input<String> credentialsSecretArn,

  /// DNS name of the Active Directory forest root.
  ///
  /// Default - `domainName`.
  final pulumi.Input<String?>? dnsTreeName,

  /// GUID of the Active Directory domain.
  required final pulumi.Input<String> domainGuid,

  /// DNS name of the Active Directory domain, for example `example.com`.
  required final pulumi.Input<String> domainName,

  /// Security identifier (SID) of the Active Directory domain.
  required final pulumi.Input<String> domainSid,

  /// Name of the gMSA account, for example `WebApp01`.
  required final pulumi.Input<String> gmsaAccountName,

  /// NetBIOS name of the Active Directory domain, for example `EXAMPLE`.
  required final pulumi.Input<String> netBiosName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsSecretArn': credentialsSecretArn,
      'dnsTreeName': ?dnsTreeName,
      'domainGuid': domainGuid,
      'domainName': domainName,
      'domainSid': domainSid,
      'gmsaAccountName': gmsaAccountName,
      'netBiosName': netBiosName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      dnsTreeName: pulumi.decodeOptionalInput(
        map['dnsTreeName'],
        pulumi.decodeString,
      ),
      domainGuid: pulumi.decodeInput(map['domainGuid'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainSid: pulumi.decodeInput(map['domainSid'], pulumi.decodeString),
      gmsaAccountName: pulumi.decodeInput(
        map['gmsaAccountName'],
        pulumi.decodeString,
      ),
      netBiosName: pulumi.decodeInput(map['netBiosName'], pulumi.decodeString),
    );
  }
}
