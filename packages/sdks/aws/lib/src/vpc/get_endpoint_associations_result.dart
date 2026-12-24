// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_associations_association.dart';

/// Result data returned by getEndpointAssociations.
class const GetEndpointAssociationsResult({
  /// Associations for the VPC Endpoint. Association blocks are documented below.
  final List<GetEndpointAssociationsAssociation>? associations,
  final String? region,
  final String? vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointAssociationsAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'vpcEndpointId': ?vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointAssociationsAssociation.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeOptional(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
