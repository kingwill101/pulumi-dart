// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Get Domain user name and password from key vault
class const DomainUserCredentialsResponse({
  /// Key vault url to get the domain username and password
  final pulumi.Input<String?>? keyVaultUrl,

  /// Domain Password secret
  final pulumi.Input<String?>? passwordSecret,

  /// Domain user name secret
  final pulumi.Input<String?>? userNameSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultUrl': ?keyVaultUrl,
      'passwordSecret': ?passwordSecret,
      'userNameSecret': ?userNameSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUrl: pulumi.decodeOptionalInput(
        map['keyVaultUrl'],
        pulumi.decodeString,
      ),
      passwordSecret: pulumi.decodeOptionalInput(
        map['passwordSecret'],
        pulumi.decodeString,
      ),
      userNameSecret: pulumi.decodeOptionalInput(
        map['userNameSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
