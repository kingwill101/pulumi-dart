// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_organization_configuration.dart';

/// Input properties used for looking up and filtering OrganizationConfiguration resources.
class const OrganizationConfigurationState({
  /// Whether to automatically enable Security Hub for new accounts in the organization.
  final pulumi.Input<bool?>? autoEnable,

  /// Whether to automatically enable Security Hub default standards for new member accounts in the organization. By default, this parameter is equal to `DEFAULT`, and new member accounts are automatically enabled with default Security Hub standards. To opt out of enabling default standards for new member accounts, set this parameter equal to `NONE`.
  final pulumi.Input<String?>? autoEnableStandards,

  /// Provides information about the way an organization is configured in Security Hub.
  final pulumi.Input<OrganizationConfigurationOrganizationConfiguration?>?
  organizationConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoEnable': ?autoEnable,
      'autoEnableStandards': ?autoEnableStandards,
      'organizationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationOrganizationConfiguration,
            Map<String, dynamic>
          >(organizationConfiguration, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeOptionalInput(
        map['autoEnable'],
        pulumi.decodeBool,
      ),
      autoEnableStandards: pulumi.decodeOptionalInput(
        map['autoEnableStandards'],
        pulumi.decodeString,
      ),
      organizationConfiguration: pulumi.decodeOptionalObjectInput(
        map['organizationConfiguration'],
        OrganizationConfigurationOrganizationConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
