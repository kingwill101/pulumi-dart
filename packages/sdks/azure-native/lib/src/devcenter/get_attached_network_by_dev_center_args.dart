// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_attached_network_by_dev_center_args_doc}
/// Arguments for getAttachedNetworkByDevCenter.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_attached_network_by_dev_center_args_doc}
class const GetAttachedNetworkByDevCenterArgs({
  /// The name of the attached NetworkConnection.
  required final pulumi.Input<String> attachedNetworkConnectionName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedNetworkConnectionName': attachedNetworkConnectionName,
      'devCenterName': devCenterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedNetworkConnectionName: pulumi.decodeInput(
        map['attachedNetworkConnectionName'],
        pulumi.decodeString,
      ),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
