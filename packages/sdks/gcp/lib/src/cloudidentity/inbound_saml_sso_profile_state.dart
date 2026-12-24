// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_saml_sso_profile_idp_config.dart';
import 'inbound_saml_sso_profile_sp_config.dart';

/// Input properties used for looking up and filtering InboundSamlSsoProfile resources.
class const InboundSamlSsoProfileState({
  /// The customer. For example: `customers/C0123abc`. If omitted, the customer of the caller is used.
  final pulumi.Input<String?>? customer,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human-readable name of the SAML SSO profile.
  final pulumi.Input<String?>? displayName,

  /// SAML identity provider configuration.
  /// Structure is documented below.
  final pulumi.Input<InboundSamlSsoProfileIdpConfig?>? idpConfig,

  /// The server-assigned ID of the SAML SSO profile (the last segment of
  /// `name`).
  final pulumi.Input<String?>? inboundSamlSsoProfileId,

  /// Resource name of the SAML SSO profile, assigned by the server.
  /// Format: `inboundSamlSsoProfiles/{inbound_saml_sso_profile_id}`.
  final pulumi.Input<String?>? name,

  /// SAML service provider configuration for this SAML SSO profile. These are the service
  /// provider details provided by Google that should be configured on the corresponding
  /// identity provider.
  /// Structure is documented below.
  final pulumi.Input<List<InboundSamlSsoProfileSpConfig>?>? spConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': ?customer,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'idpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InboundSamlSsoProfileIdpConfig,
            Map<String, dynamic>
          >(idpConfig, (value) => value.toMap()),
      'inboundSamlSsoProfileId': ?inboundSamlSsoProfileId,
      'name': ?name,
      'spConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundSamlSsoProfileSpConfig>,
            List<Map<String, dynamic>>
          >(
            spConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InboundSamlSsoProfileSpConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      idpConfig: pulumi.decodeOptionalObjectInput(
        map['idpConfig'],
        InboundSamlSsoProfileIdpConfig.fromMap,
      ),
      inboundSamlSsoProfileId: pulumi.decodeOptionalInput(
        map['inboundSamlSsoProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      spConfigs: pulumi.decodeOptionalInput(
        map['spConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InboundSamlSsoProfileSpConfig.fromMap,
        ),
      ),
    );
  }
}
