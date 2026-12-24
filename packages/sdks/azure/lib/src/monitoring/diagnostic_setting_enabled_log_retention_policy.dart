// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DiagnosticSettingEnabledLogRetentionPolicy({
  final pulumi.Input<int?>? days,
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
