// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_domain_identity_provider_configuration_identity_center_configuration.dart';

class const OrganizationDomainIdentityProviderConfiguration({
  /// IAM Identity Center configuration. See below.
  required final pulumi.Input<
    OrganizationDomainIdentityProviderConfigurationIdentityCenterConfiguration
  >
  identityCenterConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenterConfiguration':
          pulumi.Input.mapInputValue<
            OrganizationDomainIdentityProviderConfigurationIdentityCenterConfiguration,
            Map<String, dynamic>
          >(identityCenterConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenterConfiguration: pulumi.decodeObjectInput(
        map['identityCenterConfiguration'],
        OrganizationDomainIdentityProviderConfigurationIdentityCenterConfiguration
            .fromMap,
      ),
    );
  }
}
