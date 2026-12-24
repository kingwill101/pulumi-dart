// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The blob service properties for blob restore policy
class const RestorePolicyProperties({
  /// how long this blob can be restored. It should be great than zero and less than DeleteRetentionPolicy.days.
  final pulumi.Input<int?>? days,

  /// Blob restore is enabled if set to true.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
