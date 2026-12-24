// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGiVersions.
class const GetGiVersionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? shape,

  /// A list of valid GI software versions.
  final List<String>? versions,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'shape': ?shape,
      'versions': ?versions,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
