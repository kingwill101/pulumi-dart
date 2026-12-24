// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZoneFilterAccount({
  /// Filter by an account ID.
  final pulumi.Input<String?>? id,

  /// An account Name. Optional filter operators can be provided to extend refine the search:
  /// * `equal` (default)
  /// * `notEqual`
  /// * `startsWith`
  /// * `endsWith`
  /// * `contains`
  /// * `startsWithCaseSensitive`
  /// * `endsWithCaseSensitive`
  /// * `containsCaseSensitive`
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
