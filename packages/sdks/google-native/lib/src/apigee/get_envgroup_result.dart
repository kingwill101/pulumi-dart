// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvgroup.
class const GetEnvgroupResult({
  /// The time at which the environment group was created as milliseconds since epoch.
  final String? createdAt,

  /// Host names for this environment group.
  final List<String>? hostnames,

  /// The time at which the environment group was last updated as milliseconds since epoch.
  final String? lastModifiedAt,

  /// ID of the environment group.
  final String? name,

  /// State of the environment group. Values other than ACTIVE means the resource is not ready to use.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'hostnames': ?hostnames,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
