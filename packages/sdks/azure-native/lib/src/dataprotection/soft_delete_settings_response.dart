// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Soft delete related settings
class const SoftDeleteSettingsResponse({
  /// Soft delete retention duration
  final pulumi.Input<double?>? retentionDurationInDays,

  /// State of soft delete
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionDurationInDays': ?retentionDurationInDays,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDurationInDays: pulumi.decodeOptionalInput(
        map['retentionDurationInDays'],
        pulumi.decodeNumber,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
