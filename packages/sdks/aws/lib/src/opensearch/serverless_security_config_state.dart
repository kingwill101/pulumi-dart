// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_security_config_iam_federation_options.dart';
import 'serverless_security_config_iam_identity_center_options.dart';
import 'serverless_security_config_saml_options.dart';

/// Input properties used for looking up and filtering ServerlessSecurityConfig resources.
class const ServerlessSecurityConfigState({
  /// Version of the configuration.
  final pulumi.Input<String?>? configVersion,

  /// Description of the security configuration.
  final pulumi.Input<String?>? description,

  /// Configuration block for IAM Federation options. Required if `type` is set to `iamfederation`. See `iamFederationOptions` Block below for details.
  final pulumi.Input<ServerlessSecurityConfigIamFederationOptions?>?
  iamFederationOptions,

  /// Configuration block for IAM Identity Center options. Required if `type` is set to `iamidentitycenter`. See `iamIdentityCenterOptions` Block below for details.
  final pulumi.Input<ServerlessSecurityConfigIamIdentityCenterOptions?>?
  iamIdentityCenterOptions,

  /// Name of the policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for SAML options. Required if `type` is set to `saml`. See `samlOptions` Block below for details.
  final pulumi.Input<ServerlessSecurityConfigSamlOptions?>? samlOptions,

  /// Type of configuration. Valid values are `saml`, `iamidentitycenter` and `iamfederation`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configVersion': ?configVersion,
      'description': ?description,
      'iamFederationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessSecurityConfigIamFederationOptions,
            Map<String, dynamic>
          >(iamFederationOptions, (value) => value.toMap()),
      'iamIdentityCenterOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessSecurityConfigIamIdentityCenterOptions,
            Map<String, dynamic>
          >(iamIdentityCenterOptions, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'samlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessSecurityConfigSamlOptions,
            Map<String, dynamic>
          >(samlOptions, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configVersion: pulumi.decodeOptionalInput(
        map['configVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      iamFederationOptions: pulumi.decodeOptionalObjectInput(
        map['iamFederationOptions'],
        ServerlessSecurityConfigIamFederationOptions.fromMap,
      ),
      iamIdentityCenterOptions: pulumi.decodeOptionalObjectInput(
        map['iamIdentityCenterOptions'],
        ServerlessSecurityConfigIamIdentityCenterOptions.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samlOptions: pulumi.decodeOptionalObjectInput(
        map['samlOptions'],
        ServerlessSecurityConfigSamlOptions.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
