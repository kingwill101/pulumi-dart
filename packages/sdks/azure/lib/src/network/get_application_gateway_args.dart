// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_application_gateway_get_application_gateway_args_doc}
/// Arguments for getApplicationGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_application_gateway_get_application_gateway_args_doc}
class const GetApplicationGatewayArgs({
  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Application Gateway exists.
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
