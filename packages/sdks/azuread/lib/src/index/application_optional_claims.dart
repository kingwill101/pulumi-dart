// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_optional_claims_access_token.dart';
import 'application_optional_claims_id_token.dart';
import 'application_optional_claims_saml2_token.dart';

class const ApplicationOptionalClaims({
  /// One or more `accessToken` blocks as documented below.
  final pulumi.Input<List<ApplicationOptionalClaimsAccessToken>?>? accessTokens,

  /// One or more `idToken` blocks as documented below.
  final pulumi.Input<List<ApplicationOptionalClaimsIdToken>?>? idTokens,

  /// One or more `saml2Token` blocks as documented below.
  final pulumi.Input<List<ApplicationOptionalClaimsSaml2Token>?>? saml2Tokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationOptionalClaimsAccessToken>,
            List<Map<String, dynamic>>
          >(
            accessTokens,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationOptionalClaimsAccessToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idTokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationOptionalClaimsIdToken>,
            List<Map<String, dynamic>>
          >(
            idTokens,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationOptionalClaimsIdToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'saml2Tokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationOptionalClaimsSaml2Token>,
            List<Map<String, dynamic>>
          >(
            saml2Tokens,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationOptionalClaimsSaml2Token,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokens: pulumi.decodeOptionalInput(
        map['accessTokens'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationOptionalClaimsAccessToken.fromMap,
        ),
      ),
      idTokens: pulumi.decodeOptionalInput(
        map['idTokens'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationOptionalClaimsIdToken.fromMap,
        ),
      ),
      saml2Tokens: pulumi.decodeOptionalInput(
        map['saml2Tokens'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationOptionalClaimsSaml2Token.fromMap,
        ),
      ),
    );
  }
}
