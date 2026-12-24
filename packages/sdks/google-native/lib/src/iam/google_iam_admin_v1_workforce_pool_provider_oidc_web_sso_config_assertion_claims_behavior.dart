import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The behavior for how OIDC Claims are included in the `assertion` object used for attribute mapping and attribute condition.
enum GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  assertionClaimsBehaviorUnspecified("ASSERTION_CLAIMS_BEHAVIOR_UNSPECIFIED"),
  mergeUserInfoOverIdTokenClaims("MERGE_USER_INFO_OVER_ID_TOKEN_CLAIMS"),
  onlyIdTokenClaims("ONLY_ID_TOKEN_CLAIMS");

  static GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior
  fromValue(String value) => switch (value) {
    "ASSERTION_CLAIMS_BEHAVIOR_UNSPECIFIED" =>
      .assertionClaimsBehaviorUnspecified,
    "MERGE_USER_INFO_OVER_ID_TOKEN_CLAIMS" => .mergeUserInfoOverIdTokenClaims,
    "ONLY_ID_TOKEN_CLAIMS" => .onlyIdTokenClaims,
    _ => throw ArgumentError(
      'Unknown GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigAssertionClaimsBehavior value: $value',
    ),
  };
}
