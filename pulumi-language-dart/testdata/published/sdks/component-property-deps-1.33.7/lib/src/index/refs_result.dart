// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by refs.
class const RefsResult({
  final Map<String, List<String>>? result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': ?result,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeOptional(map['result'], (value) => pulumi.decodeMap(value, (value) => pulumi.decodeList(value, pulumi.decodeString))),
    );
  }
}
