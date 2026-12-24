// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_security_config_iam_federation_option.dart';
import 'get_serverless_security_config_iam_identity_center_option.dart';
import 'get_serverless_security_config_saml_option.dart';

/// Result data returned by getServerlessSecurityConfig.
class const GetServerlessSecurityConfigResult({
  /// Version of the security configuration.
  final String? configVersion,

  /// Date the configuration was created.
  final String? createdDate,

  /// Description of the security configuration.
  final String? description,

  /// IAM Federation options for the security configuration.
  final List<GetServerlessSecurityConfigIamFederationOption>?
  iamFederationOptions,

  /// IAM Identity Center options for the security configuration.
  final List<GetServerlessSecurityConfigIamIdentityCenterOption>?
  iamIdentityCenterOptions,
  final String? id,

  /// Date the configuration was last modified.
  final String? lastModifiedDate,
  final String? region,

  /// SAML options for the security configuration.
  final List<GetServerlessSecurityConfigSamlOption>? samlOptions,

  /// Type of security configuration.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configVersion': ?configVersion,
      'createdDate': ?createdDate,
      'description': ?description,
      'iamFederationOptions': ?switch (iamFederationOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerlessSecurityConfigIamFederationOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'iamIdentityCenterOptions': ?switch (iamIdentityCenterOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerlessSecurityConfigIamIdentityCenterOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastModifiedDate': ?lastModifiedDate,
      'region': ?region,
      'samlOptions': ?switch (samlOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerlessSecurityConfigSamlOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configVersion: pulumi.decodeOptional(
        map['configVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      iamFederationOptions: pulumi.decodeOptional(
        map['iamFederationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigIamFederationOption.fromMap,
        ),
      ),
      iamIdentityCenterOptions: pulumi.decodeOptional(
        map['iamIdentityCenterOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigIamIdentityCenterOption.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      samlOptions: pulumi.decodeOptional(
        map['samlOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessSecurityConfigSamlOption.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
