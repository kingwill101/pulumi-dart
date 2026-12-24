// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_datacenters_datacenter.dart';

/// Result data returned by getDatacenters.
class const GetDatacentersResult({
  final List<String>? datacenterIds,
  final List<GetDatacentersDatacenter>? datacenters,
  final List<String>? descriptions,

  /// The ID of this resource.
  final String? id,
  final List<String>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datacenterIds': ?datacenterIds,
      'datacenters': ?switch (datacenters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatacentersDatacenter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'descriptions': ?descriptions,
      'id': ?id,
      'names': ?names,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datacenterIds: pulumi.decodeOptional(
        map['datacenterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      datacenters: pulumi.decodeOptional(
        map['datacenters'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatacentersDatacenter.fromMap),
      ),
      descriptions: pulumi.decodeOptional(
        map['descriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
