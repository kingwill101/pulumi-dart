// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  final String? charset,
  final String? collation,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instance,
  final String? name,
  final String? project,
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': ?charset,
      'collation': ?collation,
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'instance': ?instance,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeOptional(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
