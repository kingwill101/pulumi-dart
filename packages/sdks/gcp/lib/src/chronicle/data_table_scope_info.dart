// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTableScopeInfo({
  /// Contains the list of scope names of the data table. If the list is empty,
  /// the data table is treated as unscoped. The scope names should be
  /// full resource names and should be of the format:
  /// "projects/{project}/locations/{location}/instances/{instance}/dataAccessScopes/{scope_name}"
  required final pulumi.Input<List<String>> dataAccessScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataAccessScopes': dataAccessScopes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAccessScopes: pulumi.decodeInput(
        map['dataAccessScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
