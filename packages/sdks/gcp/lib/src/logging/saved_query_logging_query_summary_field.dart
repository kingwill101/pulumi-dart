// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SavedQueryLoggingQuerySummaryField({
  /// The field from the LogEntry to include in the summary line.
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
