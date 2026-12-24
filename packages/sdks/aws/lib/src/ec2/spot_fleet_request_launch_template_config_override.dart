// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spot_fleet_request_launch_template_config_override_instance_requirements.dart';

class const SpotFleetRequestLaunchTemplateConfigOverride({
  /// The availability zone in which to place the request.
  final pulumi.Input<String?>? availabilityZone,

  /// The instance requirements. See below.
  final pulumi.Input<
    SpotFleetRequestLaunchTemplateConfigOverrideInstanceRequirements?
  >?
  instanceRequirements,

  /// The type of instance to request.
  final pulumi.Input<String?>? instanceType,

  /// The priority for the launch template override. The lower the number, the higher the priority. If no number is set, the launch template override has the lowest priority.
  final pulumi.Input<double?>? priority,

  /// The maximum spot bid for this override request.
  final pulumi.Input<String?>? spotPrice,

  /// The subnet in which to launch the requested instance.
  final pulumi.Input<String?>? subnetId,

  /// The capacity added to the fleet by a fulfilled request.
  final pulumi.Input<double?>? weightedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'instanceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            SpotFleetRequestLaunchTemplateConfigOverrideInstanceRequirements,
            Map<String, dynamic>
          >(instanceRequirements, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'priority': ?priority,
      'spotPrice': ?spotPrice,
      'subnetId': ?subnetId,
      'weightedCapacity': ?weightedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      instanceRequirements: pulumi.decodeOptionalObjectInput(
        map['instanceRequirements'],
        SpotFleetRequestLaunchTemplateConfigOverrideInstanceRequirements
            .fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      spotPrice: pulumi.decodeOptionalInput(
        map['spotPrice'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      weightedCapacity: pulumi.decodeOptionalInput(
        map['weightedCapacity'],
        pulumi.decodeNumber,
      ),
    );
  }
}
