// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceLfTagTableWithColumnsColumnWildcard({
  /// Set of column names for the table to exclude. If `excludedColumnNames` is included, `wildcard` must be set to `true` to avoid Terraform reporting a difference.
  final pulumi.Input<List<String>?>? excludedColumnNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'excludedColumnNames': ?excludedColumnNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedColumnNames: pulumi.decodeOptionalInput(
        map['excludedColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
