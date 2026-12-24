// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by fail.
class const FailResult({
  final String? message,
  final bool? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeBool),
    );
  }
}
