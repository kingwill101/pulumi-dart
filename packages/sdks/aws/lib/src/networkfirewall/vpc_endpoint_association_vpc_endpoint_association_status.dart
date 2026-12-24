// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_association_vpc_endpoint_association_status_association_sync_state.dart';

class const VpcEndpointAssociationVpcEndpointAssociationStatus({
  /// Set of subnets configured for use by the VPC Endpoint Association.
  required final pulumi.Input<
    List<VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncState>
  >
  associationSyncStates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationSyncStates':
          pulumi.Input.mapInputValue<
            List<
              VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncState
            >,
            List<Map<String, dynamic>>
          >(
            associationSyncStates,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationSyncStates: pulumi.decodeInput(
        map['associationSyncStates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcEndpointAssociationVpcEndpointAssociationStatusAssociationSyncState
              .fromMap,
        ),
      ),
    );
  }
}
