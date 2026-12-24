// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datazone_environment_blueprint_configuration_environment_blueprint_configuration_args_doc}
/// The set of arguments for EnvironmentBlueprintConfiguration.
/// {@endtemplate}
/// {@macro pulumi_datazone_environment_blueprint_configuration_environment_blueprint_configuration_args_doc}
class const EnvironmentBlueprintConfigurationArgs({
  /// ID of the Domain.
  required final pulumi.Input<String> domainId,

  /// Regions in which the blueprint is enabled
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> enabledRegions,

  /// ID of the Environment Blueprint
  required final pulumi.Input<String> environmentBlueprintId,

  /// A map of global parameters to configure for the blueprint across all regions.
  final pulumi.Input<Map<String, String>?>? globalParameters,

  /// ARN of the manage access role with which this blueprint is created.
  final pulumi.Input<String?>? manageAccessRoleArn,

  /// ARN of the provisioning role with which this blueprint is created.
  final pulumi.Input<String?>? provisioningRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parameters for each region in which the blueprint is enabled
  final pulumi.Input<Map<String, Map<String, String>>?>? regionalParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'enabledRegions': enabledRegions,
      'environmentBlueprintId': environmentBlueprintId,
      'globalParameters': ?globalParameters,
      'manageAccessRoleArn': ?manageAccessRoleArn,
      'provisioningRoleArn': ?provisioningRoleArn,
      'region': ?region,
      'regionalParameters': ?regionalParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      enabledRegions: pulumi.decodeInput(
        map['enabledRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentBlueprintId: pulumi.decodeInput(
        map['environmentBlueprintId'],
        pulumi.decodeString,
      ),
      globalParameters: pulumi.decodeOptionalInput(
        map['globalParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      manageAccessRoleArn: pulumi.decodeOptionalInput(
        map['manageAccessRoleArn'],
        pulumi.decodeString,
      ),
      provisioningRoleArn: pulumi.decodeOptionalInput(
        map['provisioningRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionalParameters: pulumi.decodeOptionalInput(
        map['regionalParameters'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
