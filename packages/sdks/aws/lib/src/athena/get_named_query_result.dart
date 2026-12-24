// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamedQuery.
class const GetNamedQueryResult({
  /// Database to which the query belongs.
  final String? database,

  /// Brief explanation of the query.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Text of the query itself.
  final String? querystring,
  final String? region,
  final String? workgroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'querystring': ?querystring,
      'region': ?region,
      'workgroup': ?workgroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      querystring: pulumi.decodeOptional(
        map['querystring'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      workgroup: pulumi.decodeOptional(map['workgroup'], pulumi.decodeString),
    );
  }
}
