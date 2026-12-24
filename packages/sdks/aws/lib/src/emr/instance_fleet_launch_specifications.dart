// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_fleet_launch_specifications_on_demand_specification.dart';
import 'instance_fleet_launch_specifications_spot_specification.dart';

class const InstanceFleetLaunchSpecifications({
  /// Configuration block for on demand instances launch specifications
  final pulumi.Input<
    List<InstanceFleetLaunchSpecificationsOnDemandSpecification>?
  >?
  onDemandSpecifications,

  /// Configuration block for spot instances launch specifications
  final pulumi.Input<List<InstanceFleetLaunchSpecificationsSpotSpecification>?>?
  spotSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemandSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFleetLaunchSpecificationsOnDemandSpecification>,
            List<Map<String, dynamic>>
          >(
            onDemandSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFleetLaunchSpecificationsOnDemandSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spotSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFleetLaunchSpecificationsSpotSpecification>,
            List<Map<String, dynamic>>
          >(
            spotSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFleetLaunchSpecificationsSpotSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemandSpecifications: pulumi.decodeOptionalInput(
        map['onDemandSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFleetLaunchSpecificationsOnDemandSpecification.fromMap,
        ),
      ),
      spotSpecifications: pulumi.decodeOptionalInput(
        map['spotSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFleetLaunchSpecificationsSpotSpecification.fromMap,
        ),
      ),
    );
  }
}
