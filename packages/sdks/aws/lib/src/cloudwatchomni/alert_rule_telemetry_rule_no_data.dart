// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleTelemetryRuleNoData({
  /// State to report when an evaluation returns no data. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`.
  required final pulumi.Input<String> treatAs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'treatAs': treatAs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      treatAs: pulumi.decodeInput(map['treatAs'], pulumi.decodeString),
    );
  }
}
