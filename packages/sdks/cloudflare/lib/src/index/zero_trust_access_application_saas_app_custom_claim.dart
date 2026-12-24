// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_saas_app_custom_claim_source.dart';

class const ZeroTrustAccessApplicationSaasAppCustomClaim({
  /// The name of the claim.
  final pulumi.Input<String?>? name,

  /// If the claim is required when building an OIDC token.
  final pulumi.Input<bool?>? required,

  /// The scope of the claim.
  /// Available values: "groups", "profile", "email", "openid".
  final pulumi.Input<String?>? scope,
  final pulumi.Input<ZeroTrustAccessApplicationSaasAppCustomClaimSource?>?
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'required': ?required,
      'scope': ?scope,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationSaasAppCustomClaimSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ZeroTrustAccessApplicationSaasAppCustomClaimSource.fromMap,
      ),
    );
  }
}
