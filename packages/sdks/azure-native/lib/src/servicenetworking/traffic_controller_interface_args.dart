// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_configurations.dart';

/// {@template pulumi_servicenetworking_traffic_controller_interface_args_doc}
/// The set of arguments for TrafficControllerInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_traffic_controller_interface_args_doc}
class const TrafficControllerInterfaceArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Security Policy Configuration
  final pulumi.Input<SecurityPolicyConfigurations?>?
  securityPolicyConfigurations,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// traffic controller name for path
  final pulumi.Input<String?>? trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'securityPolicyConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyConfigurations,
            Map<String, dynamic>
          >(securityPolicyConfigurations, (value) => value.toMap()),
      'tags': ?tags,
      'trafficControllerName': ?trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicyConfigurations: pulumi.decodeOptionalObjectInput(
        map['securityPolicyConfigurations'],
        SecurityPolicyConfigurations.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficControllerName: pulumi.decodeOptionalInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
    );
  }
}
