// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_optional_claim_access_token.dart';
import 'get_application_optional_claim_id_token.dart';
import 'get_application_optional_claim_saml2_token.dart';

class const GetApplicationOptionalClaim({
  /// One or more `accessToken` blocks as documented below.
  final pulumi.Input<List<GetApplicationOptionalClaimAccessToken>?>?
  accessTokens,

  /// One or more `idToken` blocks as documented below.
  final pulumi.Input<List<GetApplicationOptionalClaimIdToken>?>? idTokens,

  /// One or more `saml2Token` blocks as documented below.
  final pulumi.Input<List<GetApplicationOptionalClaimSaml2Token>?>? saml2Tokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetApplicationOptionalClaimAccessToken>,
            List<Map<String, dynamic>>
          >(
            accessTokens,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationOptionalClaimAccessToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idTokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetApplicationOptionalClaimIdToken>,
            List<Map<String, dynamic>>
          >(
            idTokens,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationOptionalClaimIdToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'saml2Tokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetApplicationOptionalClaimSaml2Token>,
            List<Map<String, dynamic>>
          >(
            saml2Tokens,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationOptionalClaimSaml2Token,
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
          GetApplicationOptionalClaimAccessToken.fromMap,
        ),
      ),
      idTokens: pulumi.decodeOptionalInput(
        map['idTokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationOptionalClaimIdToken.fromMap,
        ),
      ),
      saml2Tokens: pulumi.decodeOptionalInput(
        map['saml2Tokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationOptionalClaimSaml2Token.fromMap,
        ),
      ),
    );
  }
}
