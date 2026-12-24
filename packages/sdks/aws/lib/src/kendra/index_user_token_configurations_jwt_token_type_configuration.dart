// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexUserTokenConfigurationsJwtTokenTypeConfiguration({
  /// Regular expression that identifies the claim. Minimum length of 1. Maximum length of 100.
  final pulumi.Input<String?>? claimRegex,

  /// Group attribute field. Minimum length of 1. Maximum length of 100.
  final pulumi.Input<String?>? groupAttributeField,

  /// Issuer of the token. Minimum length of 1. Maximum length of 65.
  final pulumi.Input<String?>? issuer,

  /// Location of the key. Valid values are `URL` or `SECRET_MANAGER`.
  required final pulumi.Input<String> keyLocation,

  /// ARN of the secret.
  final pulumi.Input<String?>? secretsManagerArn,

  /// Signing key URL. Valid pattern is `^(https?|ftp|file):\/\/([^\s]*)`.
  final pulumi.Input<String?>? url,

  /// User name attribute field. Minimum length of 1. Maximum length of 100.
  final pulumi.Input<String?>? userNameAttributeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimRegex': ?claimRegex,
      'groupAttributeField': ?groupAttributeField,
      'issuer': ?issuer,
      'keyLocation': keyLocation,
      'secretsManagerArn': ?secretsManagerArn,
      'url': ?url,
      'userNameAttributeField': ?userNameAttributeField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimRegex: pulumi.decodeOptionalInput(
        map['claimRegex'],
        pulumi.decodeString,
      ),
      groupAttributeField: pulumi.decodeOptionalInput(
        map['groupAttributeField'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      keyLocation: pulumi.decodeInput(map['keyLocation'], pulumi.decodeString),
      secretsManagerArn: pulumi.decodeOptionalInput(
        map['secretsManagerArn'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userNameAttributeField: pulumi.decodeOptionalInput(
        map['userNameAttributeField'],
        pulumi.decodeString,
      ),
    );
  }
}
