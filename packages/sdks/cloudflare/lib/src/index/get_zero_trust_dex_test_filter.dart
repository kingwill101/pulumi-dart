// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDexTestFilter({
  /// Filter by test type.
  /// Available values: "http", "traceroute".
  final pulumi.Input<String?>? kind,

  /// Filter by test name.
  final pulumi.Input<String?>? testName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': ?kind, 'testName': ?testName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      testName: pulumi.decodeOptionalInput(
        map['testName'],
        pulumi.decodeString,
      ),
    );
  }
}
