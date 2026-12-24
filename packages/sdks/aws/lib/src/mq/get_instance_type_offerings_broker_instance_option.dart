// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_type_offerings_broker_instance_option_availability_zone.dart';

class const GetInstanceTypeOfferingsBrokerInstanceOption({
  /// List of available Availability Zones. See `availabilityZones` Block below.
  required final pulumi.Input<
    List<GetInstanceTypeOfferingsBrokerInstanceOptionAvailabilityZone>
  >
  availabilityZones,

  /// Filter response by engine type.
  required final pulumi.Input<String> engineType,

  /// Filter response by host instance type.
  required final pulumi.Input<String> hostInstanceType,

  /// Filter response by storage type.
  required final pulumi.Input<String> storageType,

  /// List of supported deployment modes.
  required final pulumi.Input<List<String>> supportedDeploymentModes,

  /// List of supported engine versions.
  required final pulumi.Input<List<String>> supportedEngineVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones':
          pulumi.Input.mapInputValue<
            List<GetInstanceTypeOfferingsBrokerInstanceOptionAvailabilityZone>,
            List<Map<String, dynamic>>
          >(
            availabilityZones,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceTypeOfferingsBrokerInstanceOptionAvailabilityZone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'engineType': engineType,
      'hostInstanceType': hostInstanceType,
      'storageType': storageType,
      'supportedDeploymentModes': supportedDeploymentModes,
      'supportedEngineVersions': supportedEngineVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeOfferingsBrokerInstanceOptionAvailabilityZone.fromMap,
        ),
      ),
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
      hostInstanceType: pulumi.decodeInput(
        map['hostInstanceType'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
      supportedDeploymentModes: pulumi.decodeInput(
        map['supportedDeploymentModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedEngineVersions: pulumi.decodeInput(
        map['supportedEngineVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
