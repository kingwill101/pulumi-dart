// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saml_idp_config_response_cloudidentity_v1beta1.dart';
import 'saml_sp_config_response_cloudidentity_v1beta1.dart';

/// Result data returned by getInboundSamlSsoProfile.
class const GetInboundSamlSsoProfileCloudidentityV1beta1Result({
  /// Immutable. The customer. For example: `customers/C0123abc`.
  final String? customer,

  /// Human-readable name of the SAML SSO profile.
  final String? displayName,

  /// SAML identity provider configuration.
  final SamlIdpConfigResponseCloudidentityV1beta1? idpConfig,

  /// [Resource name](https://cloud.google.com/apis/design/resource_names) of the SAML SSO profile.
  final String? name,

  /// SAML service provider configuration for this SAML SSO profile. These are the service provider details provided by Google that should be configured on the corresponding identity provider.
  final SamlSpConfigResponseCloudidentityV1beta1? spConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': ?customer,
      'displayName': ?displayName,
      'idpConfig': ?idpConfig?.toMap(),
      'name': ?name,
      'spConfig': ?spConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptional(map['customer'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      idpConfig: pulumi.decodeNullableObject(
        map['idpConfig'],
        SamlIdpConfigResponseCloudidentityV1beta1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      spConfig: pulumi.decodeNullableObject(
        map['spConfig'],
        SamlSpConfigResponseCloudidentityV1beta1.fromMap,
      ),
    );
  }
}
