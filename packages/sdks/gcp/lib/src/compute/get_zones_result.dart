// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZones.
class const GetZonesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of zones available in the given region
  final List<String>? names,
  final String? project,
  final String? region,
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'names': ?names,
      'project': ?project,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
