// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_inbound_saml_config_idp_config.dart';
import 'tenant_inbound_saml_config_sp_config.dart';

/// {@template pulumi_identityplatform_tenant_inbound_saml_config_tenant_inbound_saml_config_args_doc}
/// The set of arguments for TenantInboundSamlConfig.
/// {@endtemplate}
/// {@macro pulumi_identityplatform_tenant_inbound_saml_config_tenant_inbound_saml_config_args_doc}
class const TenantInboundSamlConfigArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human friendly display name.
  required final pulumi.Input<String> displayName,

  /// If this config allows users to sign in with the provider.
  final pulumi.Input<bool?>? enabled,

  /// SAML IdP configuration when the project acts as the relying party
  /// Structure is documented below.
  required final pulumi.Input<TenantInboundSamlConfigIdpConfig> idpConfig,

  /// The name of the InboundSamlConfig resource. Must start with 'saml.' and can only have alphanumeric characters,
  /// hyphens, underscores or periods. The part after 'saml.' must also start with a lowercase letter, end with an
  /// alphanumeric character, and have at least 2 characters.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// SAML SP (Service Provider) configuration when the project acts as the relying party to receive
  /// and accept an authentication assertion issued by a SAML identity provider.
  /// Structure is documented below.
  required final pulumi.Input<TenantInboundSamlConfigSpConfig> spConfig,

  /// The name of the tenant where this inbound SAML config resource exists
  required final pulumi.Input<String> tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'enabled': ?enabled,
      'idpConfig':
          pulumi.Input.mapInputValue<
            TenantInboundSamlConfigIdpConfig,
            Map<String, dynamic>
          >(idpConfig, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'spConfig':
          pulumi.Input.mapInputValue<
            TenantInboundSamlConfigSpConfig,
            Map<String, dynamic>
          >(spConfig, (value) => value.toMap()),
      'tenant': tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idpConfig: pulumi.decodeObjectInput(
        map['idpConfig'],
        TenantInboundSamlConfigIdpConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spConfig: pulumi.decodeObjectInput(
        map['spConfig'],
        TenantInboundSamlConfigSpConfig.fromMap,
      ),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
    );
  }
}
