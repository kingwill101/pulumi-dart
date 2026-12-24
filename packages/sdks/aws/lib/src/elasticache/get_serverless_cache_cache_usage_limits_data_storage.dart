// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessCacheCacheUsageLimitsDataStorage({
  /// The maximum number of ECPUs the cache can consume per second.
  required final pulumi.Input<int> maximum,

  /// The minimum number of ECPUs the cache can consume per second.
  required final pulumi.Input<int> minimum,

  /// The unit that the storage is measured in.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximum': maximum,
      'minimum': minimum,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
