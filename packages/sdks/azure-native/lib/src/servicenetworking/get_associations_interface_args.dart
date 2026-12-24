// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_get_associations_interface_args_doc}
/// Arguments for getAssociationsInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_get_associations_interface_args_doc}
class const GetAssociationsInterfaceArgs({
  /// Name of Association
  required final pulumi.Input<String> associationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': associationName,
      'resourceGroupName': resourceGroupName,
      'trafficControllerName': trafficControllerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeInput(
        map['associationName'],
        pulumi.decodeString,
      ),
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
