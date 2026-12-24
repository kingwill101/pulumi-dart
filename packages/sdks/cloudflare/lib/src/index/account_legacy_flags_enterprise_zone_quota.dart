// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountLegacyFlagsEnterpriseZoneQuota({
  /// Number of additional Enterprise zones available. Returns 0 if the quota is not allocated or is exhausted.
  final pulumi.Input<int?>? available,

  /// Current number of Enterprise zones.
  final pulumi.Input<int?>? current,

  /// Maximum number of Enterprise zones allowed.
  final pulumi.Input<int?>? maximum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': ?available,
      'current': ?current,
      'maximum': ?maximum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeOptionalInput(map['available'], pulumi.decodeInt),
      current: pulumi.decodeOptionalInput(map['current'], pulumi.decodeInt),
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeInt),
    );
  }
}
