// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to an AgriService data connector.
class const DataConnectorCredentialsResponse({
  /// Client Id associated with the provider, if type of credentials is OAuthClientCredentials.
  final pulumi.Input<String?>? clientId,

  /// Name of the key vault key.
  final pulumi.Input<String?>? keyName,

  /// Uri of the key vault
  final pulumi.Input<String?>? keyVaultUri,

  /// Version of the key vault key.
  final pulumi.Input<String?>? keyVersion,

  /// Type of credential.
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'keyName': ?keyName,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
