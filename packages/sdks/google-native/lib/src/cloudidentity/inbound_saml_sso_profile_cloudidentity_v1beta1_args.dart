// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saml_idp_config_cloudidentity_v1beta1.dart';

/// {@template pulumi_cloudidentity_v1beta1_inbound_saml_sso_profile_cloudidentity_v1beta1_args_doc}
/// The set of arguments for InboundSamlSsoProfile.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_inbound_saml_sso_profile_cloudidentity_v1beta1_args_doc}
class const InboundSamlSsoProfileCloudidentityV1beta1Args({
  /// Immutable. The customer. For example: `customers/C0123abc`.
  final pulumi.Input<String?>? customer,

  /// Human-readable name of the SAML SSO profile.
  final pulumi.Input<String?>? displayName,

  /// SAML identity provider configuration.
  final pulumi.Input<SamlIdpConfigCloudidentityV1beta1?>? idpConfig,

  /// SAML service provider configuration for this SAML SSO profile. These are the service provider details provided by Google that should be configured on the corresponding identity provider.
  final pulumi.Input<Map<String, dynamic>?>? spConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': ?customer,
      'displayName': ?displayName,
      'idpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SamlIdpConfigCloudidentityV1beta1,
            Map<String, dynamic>
          >(idpConfig, (value) => value.toMap()),
      'spConfig': ?spConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      idpConfig: pulumi.decodeOptionalObjectInput(
        map['idpConfig'],
        SamlIdpConfigCloudidentityV1beta1.fromMap,
      ),
      spConfig: pulumi.decodeOptionalInput(
        map['spConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
