// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessCacheCacheUsageLimitsDataStorage({
  /// The upper limit for data storage the cache is set to use. Must be between 1 and 5,000.
  final pulumi.Input<int?>? maximum,

  /// The lower limit for data storage the cache is set to use. Must be between 1 and 5,000.
  final pulumi.Input<int?>? minimum,

  /// The unit that the storage is measured in, in GB.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximum': ?maximum,
      'minimum': ?minimum,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeInt),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
