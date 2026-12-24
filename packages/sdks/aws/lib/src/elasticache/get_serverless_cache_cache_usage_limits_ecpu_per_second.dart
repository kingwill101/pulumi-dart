// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessCacheCacheUsageLimitsEcpuPerSecond({
  /// The maximum number of ECPUs the cache can consume per second.
  required final pulumi.Input<int> maximum,

  /// The minimum number of ECPUs the cache can consume per second.
  required final pulumi.Input<int> minimum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maximum': maximum, 'minimum': minimum};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
    );
  }
}
