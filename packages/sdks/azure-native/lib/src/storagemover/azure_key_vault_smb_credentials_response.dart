// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure Key Vault secret URIs which store the credentials.
class const AzureKeyVaultSmbCredentialsResponse({
  /// The Azure Key Vault secret URI which stores the password. Use empty string to clean-up existing value.
  final pulumi.Input<String?>? passwordUri,

  /// The Credentials type.
  /// Expected value is 'AzureKeyVaultSmb'.
  required final pulumi.Input<String> type,

  /// The Azure Key Vault secret URI which stores the username. Use empty string to clean-up existing value.
  final pulumi.Input<String?>? usernameUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordUri': ?passwordUri,
      'type': type,
      'usernameUri': ?usernameUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordUri: pulumi.decodeOptionalInput(
        map['passwordUri'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usernameUri: pulumi.decodeOptionalInput(
        map['usernameUri'],
        pulumi.decodeString,
      ),
    );
  }
}
