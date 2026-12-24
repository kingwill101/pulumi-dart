// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessCacheCacheUsageLimitsEcpuPerSecond({
  /// The maximum number of ECPUs the cache can consume per second. Must be between 1,000 and 15,000,000.
  final pulumi.Input<int?>? maximum,

  /// The minimum number of ECPUs the cache can consume per second. Must be between 1,000 and 15,000,000.
  final pulumi.Input<int?>? minimum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maximum': ?maximum, 'minimum': ?minimum};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeInt),
    );
  }
}
