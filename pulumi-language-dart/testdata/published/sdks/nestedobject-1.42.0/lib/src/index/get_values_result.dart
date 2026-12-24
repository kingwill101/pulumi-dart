// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getValues.
class const GetValuesResult({
  final List<String>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'results': ?results,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      results: pulumi.decodeOptional(map['results'], (value) => pulumi.decodeList(value, pulumi.decodeString)),
    );
  }
}
