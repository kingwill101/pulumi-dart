// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_security_perimeter_get_network_security_perimeter_args_doc}
/// Arguments for getNetworkSecurityPerimeter.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_security_perimeter_get_network_security_perimeter_args_doc}
class const GetNetworkSecurityPerimeterArgs({
  /// The name of this Network Security Perimeter.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Network Security Perimeter exists.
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
