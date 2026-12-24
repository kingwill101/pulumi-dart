// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The order by expression to be used in the report.
class const ReportConfigSorting({
  /// Direction of sort.
  final pulumi.Input<dynamic>? direction,

  /// The name of the column to sort.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
