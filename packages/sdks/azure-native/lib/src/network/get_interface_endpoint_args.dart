// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_interface_endpoint_args_doc}
/// Arguments for getInterfaceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_network_get_interface_endpoint_args_doc}
class const GetInterfaceEndpointArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the interface endpoint.
  required final pulumi.Input<String> interfaceEndpointName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'interfaceEndpointName': interfaceEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      interfaceEndpointName: pulumi.decodeInput(
        map['interfaceEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
