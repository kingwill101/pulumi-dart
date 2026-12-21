// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment {
  /// Identifier of the VPC endpoint that AWS Network Firewall has instantiated in the subnet. You use this to identify the firewall endpoint in the VPC route tables, when you redirect the VPC traffic through the endpoint.
  final pulumi.Input<String> endpointId;
  /// Current status of the VPC endpoint association attachment.
  final pulumi.Input<String> status;
  /// Message providing additional information about the current status of the attachment.
  final pulumi.Input<String> statusMessage;
  /// Unique identifier of the subnet that you've specified to be used for a VPC Endpoint Association endpoint.
  final pulumi.Input<String> subnetId;

  /// Creates a new [VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment].
  /// [endpointId] Identifier of the VPC endpoint that AWS Network Firewall has instantiated in the subnet. You use this to identify the firewall endpoint in the VPC route tables, when you redirect the VPC traffic through the endpoint.
  /// [status] Current status of the VPC endpoint association attachment.
  /// [statusMessage] Message providing additional information about the current status of the attachment.
  /// [subnetId] Unique identifier of the subnet that you've specified to be used for a VPC Endpoint Association endpoint.
  const VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment({
    required this.endpointId,
    required this.status,
    required this.statusMessage,
    required this.subnetId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointId': endpointId,
      'status': status,
      'statusMessage': statusMessage,
      'subnetId': subnetId,
    };
  }

  factory VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment.fromMap(Map<String, dynamic> map) {
    return VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment(
      endpointId: pulumi.Input.fromValue(map['endpointId'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
      statusMessage: pulumi.Input.fromValue(map['statusMessage'] as String),
      subnetId: pulumi.Input.fromValue(map['subnetId'] as String),
    );
  }
}
