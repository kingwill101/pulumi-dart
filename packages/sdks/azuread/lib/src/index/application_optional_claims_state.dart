// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_optional_claims_access_token.dart';
import 'application_optional_claims_id_token.dart';
import 'application_optional_claims_saml2_token.dart';

/// Input properties used for looking up and filtering ApplicationOptionalClaims resources.
class const ApplicationOptionalClaimsState({
  /// One or more `accessToken` blocks as documented below.
  final pulumi.Input<List<ApplicationOptionalClaimsAccessToken>?>? accessTokens,

  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// One or more `idToken` blocks as documented below.
  final pulumi.Input<List<ApplicationOptionalClaimsIdToken>?>? idTokens,

  /// One or more `saml2Token` blocks as documented below.
  ///
  /// &gt; At least one of `accessToken`, `idToken` or `saml2Token` must be specified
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
      'applicationId': ?applicationId,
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
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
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
