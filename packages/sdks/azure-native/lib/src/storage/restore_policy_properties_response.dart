// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The blob service properties for blob restore policy
class const RestorePolicyPropertiesResponse({
  /// how long this blob can be restored. It should be great than zero and less than DeleteRetentionPolicy.days.
  final pulumi.Input<int?>? days,

  /// Blob restore is enabled if set to true.
  required final pulumi.Input<bool> enabled,

  /// Deprecated in favor of minRestoreTime property.
  required final pulumi.Input<String> lastEnabledTime,

  /// Returns the minimum date and time that the restore can be started.
  required final pulumi.Input<String> minRestoreTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'enabled': enabled,
      'lastEnabledTime': lastEnabledTime,
      'minRestoreTime': minRestoreTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      lastEnabledTime: pulumi.decodeInput(
        map['lastEnabledTime'],
        pulumi.decodeString,
      ),
      minRestoreTime: pulumi.decodeInput(
        map['minRestoreTime'],
        pulumi.decodeString,
      ),
    );
  }
}
