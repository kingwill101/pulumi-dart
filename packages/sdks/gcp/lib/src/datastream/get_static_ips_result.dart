// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStaticIps.
class const GetStaticIpsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// A list of static IP addresses that Datastream will connect from.
  final List<String>? staticIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'staticIps': ?staticIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      staticIps: pulumi.decodeOptional(
        map['staticIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
