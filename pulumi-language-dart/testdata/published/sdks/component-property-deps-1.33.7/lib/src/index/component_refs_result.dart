// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Component.refs.
class const ComponentRefsResult({
  required final Map<String, List<String>> result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': result,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeMap(map['result'], (value) => pulumi.decodeList(value, pulumi.decodeString)),
    );
  }
}
