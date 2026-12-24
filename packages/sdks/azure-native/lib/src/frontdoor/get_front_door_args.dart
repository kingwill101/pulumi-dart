// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_frontdoor_get_front_door_args_doc}
/// Arguments for getFrontDoor.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_get_front_door_args_doc}
class const GetFrontDoorArgs({
  /// Name of the Front Door which is globally unique.
  required final pulumi.Input<String> frontDoorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontDoorName': frontDoorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontDoorName: pulumi.decodeInput(
        map['frontDoorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
