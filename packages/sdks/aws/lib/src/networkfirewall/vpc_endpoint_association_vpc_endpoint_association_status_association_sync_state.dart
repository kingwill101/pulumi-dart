// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_association_vpc_endpoint_association_status_association_sync_state_attachment.dart';

class const VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncState({
  /// Nested list describing the attachment status of the firewall's VPC Endpoint Association with a single VPC subnet.
  required final pulumi.Input<
    List<
      VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment
    >
  >
  attachments,

  /// Availability Zone where the subnet is configured.
  required final pulumi.Input<String> availabilityZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachments':
          pulumi.Input.mapInputValue<
            List<
              VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment
            >,
            List<Map<String, dynamic>>
          >(
            attachments,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZone': availabilityZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachments: pulumi.decodeInput(
        map['attachments'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncStateAttachment
              .fromMap,
        ),
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
    );
  }
}
