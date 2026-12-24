// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by invokeWithDefault.
class const InvokeWithDefaultResult({
  final String? result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': ?result,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
    );
  }
}
