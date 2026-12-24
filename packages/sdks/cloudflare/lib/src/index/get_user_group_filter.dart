// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserGroupFilter({
  /// The sort order of returned user groups by name (ascending or descending).
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// A string used for searching for user groups containing that substring.
  final pulumi.Input<String?>? fuzzyName,

  /// ID of the user group to be fetched.
  final pulumi.Input<String?>? id,

  /// Name of the user group to be fetched.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'fuzzyName': ?fuzzyName,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      fuzzyName: pulumi.decodeOptionalInput(
        map['fuzzyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
