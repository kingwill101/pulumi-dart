// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_arm_reference_response.dart';
import 'nat_gateway_arm_reference_response.dart';

/// Public IP Properties resource.
class const PublicIPAddressPropertiesResponse({
  /// IP Address. This is static. If the user specifies, we allocate that otherwise allocate from logical network address space.
  final pulumi.Input<String?>? ipAddress,

  /// ipAllocationScope: Azure Reference to a particular IP Pool (ALM) or a LogicalNetwork (ALL) for allocating public IP
  final pulumi.Input<String?>? ipAllocationScope,

  /// network interface or LoadBalancer frontendIPconfiguration using this public IP
  required final pulumi.Input<IPConfigurationArmReferenceResponse>
  ipConfiguration,

  /// natGateway using this public IP
  required final pulumi.Input<NatGatewayArmReferenceResponse> natGateway,

  /// Provisioning state of the public IP
  required final pulumi.Input<String> provisioningState,

  /// Whether the public IP is v4 or v6. Defaults to IPv4
  final pulumi.Input<String?>? publicIPAddressVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'ipAllocationScope': ?ipAllocationScope,
      'ipConfiguration':
          pulumi.Input.mapInputValue<
            IPConfigurationArmReferenceResponse,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'natGateway':
          pulumi.Input.mapInputValue<
            NatGatewayArmReferenceResponse,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'publicIPAddressVersion': ?publicIPAddressVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAllocationScope: pulumi.decodeOptionalInput(
        map['ipAllocationScope'],
        pulumi.decodeString,
      ),
      ipConfiguration: pulumi.decodeObjectInput(
        map['ipConfiguration'],
        IPConfigurationArmReferenceResponse.fromMap,
      ),
      natGateway: pulumi.decodeObjectInput(
        map['natGateway'],
        NatGatewayArmReferenceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
