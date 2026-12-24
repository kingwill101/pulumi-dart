// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spot_fleet_request_launch_template_config_launch_template_specification.dart';
import 'spot_fleet_request_launch_template_config_override.dart';

class const SpotFleetRequestLaunchTemplateConfig({
  /// Launch template specification. See Launch Template Specification below for more details.
  required final pulumi.Input<
    SpotFleetRequestLaunchTemplateConfigLaunchTemplateSpecification
  >
  launchTemplateSpecification,

  /// One or more override configurations. See Overrides below for more details.
  final pulumi.Input<List<SpotFleetRequestLaunchTemplateConfigOverride>?>?
  overrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateSpecification':
          pulumi.Input.mapInputValue<
            SpotFleetRequestLaunchTemplateConfigLaunchTemplateSpecification,
            Map<String, dynamic>
          >(launchTemplateSpecification, (value) => value.toMap()),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpotFleetRequestLaunchTemplateConfigOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  SpotFleetRequestLaunchTemplateConfigOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateSpecification: pulumi.decodeObjectInput(
        map['launchTemplateSpecification'],
        SpotFleetRequestLaunchTemplateConfigLaunchTemplateSpecification.fromMap,
      ),
      overrides: pulumi.decodeOptionalInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          SpotFleetRequestLaunchTemplateConfigOverride.fromMap,
        ),
      ),
    );
  }
}
