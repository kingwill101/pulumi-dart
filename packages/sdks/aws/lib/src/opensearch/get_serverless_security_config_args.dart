// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_security_config_iam_federation_option.dart';
import 'get_serverless_security_config_iam_identity_center_option.dart';
import 'get_serverless_security_config_saml_option.dart';

/// {@template pulumi_opensearch_get_serverless_security_config_get_serverless_security_config_args_doc}
/// Arguments for getServerlessSecurityConfig.
/// {@endtemplate}
/// {@macro pulumi_opensearch_get_serverless_security_config_get_serverless_security_config_args_doc}
class const GetServerlessSecurityConfigArgs({
  /// IAM Federation options for the security configuration.
  final pulumi.Input<List<GetServerlessSecurityConfigIamFederationOption>?>?
  iamFederationOptions,

  /// IAM Identity Center options for the security configuration.
  final pulumi.Input<List<GetServerlessSecurityConfigIamIdentityCenterOption>?>?
  iamIdentityCenterOptions,

  /// Unique identifier of the security configuration.
  required final pulumi.Input<String> id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// SAML options for the security configuration.
  final pulumi.Input<List<GetServerlessSecurityConfigSamlOption>?>? samlOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamFederationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetServerlessSecurityConfigIamFederationOption>,
            List<Map<String, dynamic>>
          >(
            iamFederationOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetServerlessSecurityConfigIamFederationOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iamIdentityCenterOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetServerlessSecurityConfigIamIdentityCenterOption>,
            List<Map<String, dynamic>>
          >(
            iamIdentityCenterOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetServerlessSecurityConfigIamIdentityCenterOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'region': ?region,
      'samlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetServerlessSecurityConfigSamlOption>,
            List<Map<String, dynamic>>
          >(
            samlOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetServerlessSecurityConfigSamlOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamFederationOptions: pulumi.decodeOptionalInput(
        map['iamFederationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigIamFederationOption.fromMap,
        ),
      ),
      iamIdentityCenterOptions: pulumi.decodeOptionalInput(
        map['iamIdentityCenterOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigIamIdentityCenterOption.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samlOptions: pulumi.decodeOptionalInput(
        map['samlOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigSamlOption.fromMap,
        ),
      ),
    );
  }
}
