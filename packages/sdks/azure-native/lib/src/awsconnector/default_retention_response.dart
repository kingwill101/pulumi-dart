// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DefaultRetention
class const DefaultRetentionResponse({
  /// The number of days that you want to specify for the default retention period. If Object Lock is turned on, you must specify ``Mode`` and specify either ``Days`` or ``Years``.
  final pulumi.Input<int?>? days,

  /// The default Object Lock retention mode you want to apply to new objects placed in the specified bucket. If Object Lock is turned on, you must specify ``Mode`` and specify either ``Days`` or ``Years``.
  final pulumi.Input<String?>? mode,

  /// The number of years that you want to specify for the default retention period. If Object Lock is turned on, you must specify ``Mode`` and specify either ``Days`` or ``Years``.
  final pulumi.Input<int?>? years,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'mode': ?mode, 'years': ?years};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      years: pulumi.decodeOptionalInput(map['years'], pulumi.decodeInt),
    );
  }
}
