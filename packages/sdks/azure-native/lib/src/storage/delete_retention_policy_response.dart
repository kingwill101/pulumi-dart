// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The service properties for soft delete.
class const DeleteRetentionPolicyResponse({
  /// This property when set to true allows deletion of the soft deleted blob versions and snapshots. This property cannot be used blob restore policy. This property only applies to blob service and does not apply to containers or file share.
  final pulumi.Input<bool?>? allowPermanentDelete,

  /// Indicates the number of days that the deleted item should be retained. The minimum specified value can be 1 and the maximum value can be 365.
  final pulumi.Input<int?>? days,

  /// Indicates whether DeleteRetentionPolicy is enabled.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPermanentDelete': ?allowPermanentDelete,
      'days': ?days,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPermanentDelete: pulumi.decodeOptionalInput(
        map['allowPermanentDelete'],
        pulumi.decodeBool,
      ),
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
