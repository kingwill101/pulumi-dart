// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key that can be used for joining on enrich.
class const DatasetPropertyKeyResponse({
  /// Path to the input value from the message.
  required final pulumi.Input<String> path,

  /// If true the property will be used as a primary key. At most one primary key can exists.
  final pulumi.Input<bool?>? primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'primaryKey': ?primaryKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeBool,
      ),
    );
  }
}
