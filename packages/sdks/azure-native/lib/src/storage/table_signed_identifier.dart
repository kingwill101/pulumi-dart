// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_access_policy.dart';

/// Object to set Table Access Policy.
class const TableSignedIdentifier({
  /// Access policy
  final pulumi.Input<TableAccessPolicy?>? accessPolicy,

  /// unique-64-character-value of the stored access policy.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TableAccessPolicy,
            Map<String, dynamic>
          >(accessPolicy, (value) => value.toMap()),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicy: pulumi.decodeOptionalObjectInput(
        map['accessPolicy'],
        TableAccessPolicy.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
