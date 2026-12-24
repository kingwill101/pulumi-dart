// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexUserTokenConfigurationJwtTokenTypeConfiguration({
  /// Regular expression that identifies the claim.
  required final pulumi.Input<String> claimRegex,

  /// Group attribute field.
  required final pulumi.Input<String> groupAttributeField,

  /// Issuer of the token.
  required final pulumi.Input<String> issuer,

  /// Location of the key. Valid values are `URL` or `SECRET_MANAGER`.
  required final pulumi.Input<String> keyLocation,

  /// ARN of the secret.
  required final pulumi.Input<String> secretsManagerArn,

  /// Signing key URL.
  required final pulumi.Input<String> url,

  /// User name attribute field.
  required final pulumi.Input<String> userNameAttributeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimRegex': claimRegex,
      'groupAttributeField': groupAttributeField,
      'issuer': issuer,
      'keyLocation': keyLocation,
      'secretsManagerArn': secretsManagerArn,
      'url': url,
      'userNameAttributeField': userNameAttributeField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimRegex: pulumi.decodeInput(map['claimRegex'], pulumi.decodeString),
      groupAttributeField: pulumi.decodeInput(
        map['groupAttributeField'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      keyLocation: pulumi.decodeInput(map['keyLocation'], pulumi.decodeString),
      secretsManagerArn: pulumi.decodeInput(
        map['secretsManagerArn'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      userNameAttributeField: pulumi.decodeInput(
        map['userNameAttributeField'],
        pulumi.decodeString,
      ),
    );
  }
}
