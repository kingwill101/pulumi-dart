// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A more specific scope used to identify the alerts to suppress.
class const ScopeElementResponse({
  /// The alert entity type to suppress by.
  final pulumi.Input<String?>? field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': ?field};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
    );
  }
}
