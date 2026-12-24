// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_datasources.dart';

/// Input properties used for looking up and filtering OrganizationConfiguration resources.
class const OrganizationConfigurationState({
  /// Auto-enablement configuration of GuardDuty for the member accounts in the organization. Valid values are `ALL`, `NEW`, `NONE`.
  final pulumi.Input<String?>? autoEnableOrganizationMembers,

  /// Configuration for the collected datasources. See `datasources` below. [Deprecated](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-feature-object-api-changes-march2023.html) in favor of `aws.guardduty.OrganizationConfigurationFeature` resources.
  final pulumi.Input<OrganizationConfigurationDatasources?>? datasources,

  /// Detector ID of the GuardDuty account.
  final pulumi.Input<String?>? detectorId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **NOTE:** One of `autoEnable` or `autoEnableOrganizationMembers` must be specified.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoEnableOrganizationMembers': ?autoEnableOrganizationMembers,
      'datasources':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationDatasources,
            Map<String, dynamic>
          >(datasources, (value) => value.toMap()),
      'detectorId': ?detectorId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnableOrganizationMembers: pulumi.decodeOptionalInput(
        map['autoEnableOrganizationMembers'],
        pulumi.decodeString,
      ),
      datasources: pulumi.decodeOptionalObjectInput(
        map['datasources'],
        OrganizationConfigurationDatasources.fromMap,
      ),
      detectorId: pulumi.decodeOptionalInput(
        map['detectorId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
