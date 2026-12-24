// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_arc_get_resource_bridge_appliance_get_resource_bridge_appliance_args_doc}
/// Arguments for getResourceBridgeAppliance.
/// {@endtemplate}
/// {@macro pulumi_arc_get_resource_bridge_appliance_get_resource_bridge_appliance_args_doc}
class const GetResourceBridgeApplianceArgs({
  /// The name of this Arc Resource Bridge Appliance.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Arc Resource Bridge Appliance exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
