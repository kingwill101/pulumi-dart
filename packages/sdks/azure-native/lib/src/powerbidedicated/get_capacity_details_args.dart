// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_powerbidedicated_get_capacity_details_args_doc}
/// Arguments for getCapacityDetails.
/// {@endtemplate}
/// {@macro pulumi_powerbidedicated_get_capacity_details_args_doc}
class const GetCapacityDetailsArgs({
  /// The name of the dedicated capacity. It must be a minimum of 3 characters, and a maximum of 63.
  required final pulumi.Input<String> dedicatedCapacityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedCapacityName': dedicatedCapacityName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedCapacityName: pulumi.decodeInput(
        map['dedicatedCapacityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
