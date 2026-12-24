// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_get_traffic_controller_interface_args_doc}
/// Arguments for getTrafficControllerInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_get_traffic_controller_interface_args_doc}
class const GetTrafficControllerInterfaceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'trafficControllerName': trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      trafficControllerName: pulumi.decodeInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
    );
  }
}
