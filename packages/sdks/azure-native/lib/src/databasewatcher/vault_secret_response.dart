// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The vault specific details required if using SQL authentication to connect to a target.
class const VaultSecretResponse({
  /// The Azure resource ID of the Key Vault instance storing database authentication secrets.
  final pulumi.Input<String?>? akvResourceId,

  /// The path to the Key Vault secret storing the password for authentication to a target.
  final pulumi.Input<String?>? akvTargetPassword,

  /// The path to the Key Vault secret storing the login name (aka user name, aka account name) for authentication to a target.
  final pulumi.Input<String?>? akvTargetUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'akvResourceId': ?akvResourceId,
      'akvTargetPassword': ?akvTargetPassword,
      'akvTargetUser': ?akvTargetUser,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      akvResourceId: pulumi.decodeOptionalInput(
        map['akvResourceId'],
        pulumi.decodeString,
      ),
      akvTargetPassword: pulumi.decodeOptionalInput(
        map['akvTargetPassword'],
        pulumi.decodeString,
      ),
      akvTargetUser: pulumi.decodeOptionalInput(
        map['akvTargetUser'],
        pulumi.decodeString,
      ),
    );
  }
}
