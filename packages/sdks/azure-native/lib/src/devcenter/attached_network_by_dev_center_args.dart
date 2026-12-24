// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_attached_network_by_dev_center_args_doc}
/// The set of arguments for AttachedNetworkByDevCenter.
/// {@endtemplate}
/// {@macro pulumi_devcenter_attached_network_by_dev_center_args_doc}
class const AttachedNetworkByDevCenterArgs({
  /// The name of the attached NetworkConnection.
  final pulumi.Input<String?>? attachedNetworkConnectionName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The resource ID of the NetworkConnection you want to attach.
  required final pulumi.Input<String> networkConnectionId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedNetworkConnectionName': ?attachedNetworkConnectionName,
      'devCenterName': devCenterName,
      'networkConnectionId': networkConnectionId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedNetworkConnectionName: pulumi.decodeOptionalInput(
        map['attachedNetworkConnectionName'],
        pulumi.decodeString,
      ),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      networkConnectionId: pulumi.decodeInput(
        map['networkConnectionId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
