// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppVpcScSetting({
  /// (Output)
  /// The allowed HTTP(s) origins that OpenAPI tools in the App are
  /// able to directly call when VPC Service Controls are enabled. These strings
  /// must match the origin exactly, including the port if specified. For
  /// example, "https://example.com" or "https://example.com:443". This list does
  /// not yet apply to Python tools that may make direct HTTP calls.
  final pulumi.Input<List<String>?>? allowedOrigins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedOrigins': ?allowedOrigins};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
