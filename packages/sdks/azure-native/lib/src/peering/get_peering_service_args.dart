// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_peering_service_args_doc}
/// Arguments for getPeeringService.
/// {@endtemplate}
/// {@macro pulumi_peering_get_peering_service_args_doc}
class const GetPeeringServiceArgs({
  /// The name of the peering.
  required final pulumi.Input<String> peeringServiceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringServiceName': peeringServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringServiceName: pulumi.decodeInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
