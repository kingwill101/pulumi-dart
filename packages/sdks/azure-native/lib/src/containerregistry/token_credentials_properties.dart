// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_certificate.dart';
import 'token_password.dart';

/// The properties of the credentials that can be used for authenticating the token.
class const TokenCredentialsProperties({
  final pulumi.Input<List<TokenCertificate>?>? certificates,
  final pulumi.Input<List<TokenPassword>?>? passwords,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<TokenCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<TokenCertificate, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'passwords':
          ?pulumi.Input.mapOptionalInputValue<
            List<TokenPassword>,
            List<Map<String, dynamic>>
          >(
            passwords,
            (value) =>
                pulumi.Input.encodeList<TokenPassword, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, TokenCertificate.fromMap),
      ),
      passwords: pulumi.decodeOptionalInput(
        map['passwords'],
        (value) => pulumi.decodeObjectList(value, TokenPassword.fromMap),
      ),
    );
  }
}
