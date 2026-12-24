// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_natrule_response.dart';
import 'nat_gateway_status_response.dart';
import 'public_ipaddress_arm_reference_response.dart';
import 'virtual_network_subnet_arm_reference_response.dart';

/// Nat Gateway resource properties
class const NatGatewayPropertiesResponse({
  /// List of inbound NAT rules. InboundNATRules can only be set after the NAT Gateway has been associated with a vnet. Removed in 2026-04-01-preview; use InboundRule Child resource instead.
  final pulumi.Input<List<InboundNATRuleResponse>?>? inboundNATRules,

  /// Provisioning state of the public IP
  required final pulumi.Input<String> provisioningState,

  /// List of public ip addresses that the gateway can use for NAT.
  final pulumi.Input<List<PublicIPAddressArmReferenceResponse>?>?
  publicIPAddresses,

  /// The observed state of Nat Gateway
  required final pulumi.Input<NatGatewayStatusResponse> status,

  /// List of subnets associated with the nat gateway. These can only be vnet subnets and must be from the same vnet
  required final pulumi.Input<List<VirtualNetworkSubnetArmReferenceResponse>>
  subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundNATRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNATRuleResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNATRules,
            (value) =>
                pulumi.Input.encodeList<
                  InboundNATRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicIPAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<PublicIPAddressArmReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            publicIPAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  PublicIPAddressArmReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status':
          pulumi.Input.mapInputValue<
            NatGatewayStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'subnets':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkSubnetArmReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkSubnetArmReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundNATRules: pulumi.decodeOptionalInput(
        map['inboundNATRules'],
        (value) =>
            pulumi.decodeObjectList(value, InboundNATRuleResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddresses: pulumi.decodeOptionalInput(
        map['publicIPAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          PublicIPAddressArmReferenceResponse.fromMap,
        ),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        NatGatewayStatusResponse.fromMap,
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkSubnetArmReferenceResponse.fromMap,
        ),
      ),
    );
  }
}
