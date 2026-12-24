// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_saas_app_custom_claim_source.dart';

class const GetZeroTrustAccessApplicationsResultSaasAppCustomClaim({
  /// The name of the claim.
  required final pulumi.Input<String> name,

  /// If the claim is required when building an OIDC token.
  required final pulumi.Input<bool> required,

  /// The scope of the claim.
  /// Available values: "groups", "profile", "email", "openid".
  required final pulumi.Input<String> scope,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultSaasAppCustomClaimSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'required': required,
      'scope': scope,
      'source':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultSaasAppCustomClaimSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        GetZeroTrustAccessApplicationsResultSaasAppCustomClaimSource.fromMap,
      ),
    );
  }
}
