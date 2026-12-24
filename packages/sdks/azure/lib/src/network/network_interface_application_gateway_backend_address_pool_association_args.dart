// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_interface_application_gateway_backend_address_pool_association_network_interface_application_gateway_backend_address_pool_association_args_doc}
/// The set of arguments for NetworkInterfaceApplicationGatewayBackendAddressPoolAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_network_interface_application_gateway_backend_address_pool_association_network_interface_application_gateway_backend_address_pool_association_args_doc}
class const NetworkInterfaceApplicationGatewayBackendAddressPoolAssociationArgs({
  /// The ID of the Application Gateway's Backend Address Pool which this Network Interface which should be connected to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> backendAddressPoolId,

  /// The Name of the IP Configuration within the Network Interface which should be connected to the Backend Address Pool. Changing this forces a new resource to be created.
  required final pulumi.Input<String> ipConfigurationName,

  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': backendAddressPoolId,
      'ipConfigurationName': ipConfigurationName,
      'networkInterfaceId': networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      ipConfigurationName: pulumi.decodeInput(
        map['ipConfigurationName'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
