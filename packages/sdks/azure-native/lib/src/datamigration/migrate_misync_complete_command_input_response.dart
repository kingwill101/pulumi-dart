// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input for command that completes online migration for an Azure SQL Database Managed Instance.
class const MigrateMISyncCompleteCommandInputResponse({
  /// Name of managed instance database
  required final pulumi.Input<String> sourceDatabaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceDatabaseName': sourceDatabaseName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceDatabaseName: pulumi.decodeInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
