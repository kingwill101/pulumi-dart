// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subnetworks_subnetwork.dart';

/// Result data returned by getSubnetworks.
class const GetSubnetworksResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,
  final String? region,

  /// A list of all retrieved GCE subnetworks. Structure is defined below.
  final List<GetSubnetworksSubnetwork>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'subnetworks': ?switch (subnetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubnetworksSubnetwork,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      subnetworks: pulumi.decodeOptional(
        map['subnetworks'],
        (value) =>
            pulumi.decodeObjectList(value, GetSubnetworksSubnetwork.fromMap),
      ),
    );
  }
}
