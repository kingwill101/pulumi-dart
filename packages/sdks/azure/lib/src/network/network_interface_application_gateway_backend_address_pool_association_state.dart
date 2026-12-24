// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkInterfaceApplicationGatewayBackendAddressPoolAssociation resources.
class const NetworkInterfaceApplicationGatewayBackendAddressPoolAssociationState({
  /// The ID of the Application Gateway's Backend Address Pool which this Network Interface which should be connected to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? backendAddressPoolId,

  /// The Name of the IP Configuration within the Network Interface which should be connected to the Backend Address Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? ipConfigurationName,

  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'ipConfigurationName': ?ipConfigurationName,
      'networkInterfaceId': ?networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeOptionalInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      ipConfigurationName: pulumi.decodeOptionalInput(
        map['ipConfigurationName'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
