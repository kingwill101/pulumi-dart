// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMonitorDefaultApplicationKey.
class const GetMonitorDefaultApplicationKeyResult({
  /// The user that created the Application key.
  final String? createdBy,

  /// The value of the Application key.
  final String? key,

  /// The name of the Application key.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': ?createdBy,
      'key': ?key,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
