// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_string_type.dart';

/// Database connection string information.
class const ConnStringInfo({
  /// Connection string value.
  final pulumi.Input<String?>? connectionString,

  /// Name of connection string.
  final pulumi.Input<String?>? name,

  /// Type of database.
  final pulumi.Input<ConnectionStringType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'name': ?name,
      'type': ?pulumi.Input.mapOptionalInputValue<ConnectionStringType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ConnectionStringType.fromValue,
      ),
    );
  }
}
