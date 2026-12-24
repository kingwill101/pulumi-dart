// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesOracleNosqlConnectionProperties({
  /// The content of the private key file (PEM file)
  /// corresponding to the API key of the fingerprint.
  final pulumi.Input<String?>? privateKeyFile,

  /// The passphrase of the private key.
  final pulumi.Input<String?>? privateKeyPassphraseSecret,

  /// The fingerprint of the API Key of the user specified by the userId.
  final pulumi.Input<String?>? publicKeyFingerprint,

  /// The name of the region. e.g.: us-ashburn-1
  final pulumi.Input<String?>? region,

  /// The technology type of OracleNosqlConnection.
  final pulumi.Input<String?>? technologyType,

  /// The OCID of the OCI tenancy.
  final pulumi.Input<String?>? tenancyId,

  /// Specifies that the user intends to authenticate to the instance using a
  /// resource principal.
  final pulumi.Input<bool?>? useResourcePrincipal,

  /// The OCID of the OCI user who will access the Oracle NoSQL database.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateKeyFile': ?privateKeyFile,
      'privateKeyPassphraseSecret': ?privateKeyPassphraseSecret,
      'publicKeyFingerprint': ?publicKeyFingerprint,
      'region': ?region,
      'technologyType': ?technologyType,
      'tenancyId': ?tenancyId,
      'useResourcePrincipal': ?useResourcePrincipal,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateKeyFile: pulumi.decodeOptionalInput(
        map['privateKeyFile'],
        pulumi.decodeString,
      ),
      privateKeyPassphraseSecret: pulumi.decodeOptionalInput(
        map['privateKeyPassphraseSecret'],
        pulumi.decodeString,
      ),
      publicKeyFingerprint: pulumi.decodeOptionalInput(
        map['publicKeyFingerprint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      tenancyId: pulumi.decodeOptionalInput(
        map['tenancyId'],
        pulumi.decodeString,
      ),
      useResourcePrincipal: pulumi.decodeOptionalInput(
        map['useResourcePrincipal'],
        pulumi.decodeBool,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
