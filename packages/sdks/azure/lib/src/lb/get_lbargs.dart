// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lb_get_lb_get_lbargs_doc}
/// Arguments for getLB.
/// {@endtemplate}
/// {@macro pulumi_lb_get_lb_get_lbargs_doc}
class const GetLBArgs({
  /// Specifies the name of the Load Balancer.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Load Balancer exists.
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
