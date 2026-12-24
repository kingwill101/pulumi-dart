// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RowLevelSecurityStatisticsResponse({
  /// [Preview] Whether any accessed data was protected by row access policies.
  required final pulumi.Input<bool> rowLevelSecurityApplied,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rowLevelSecurityApplied': rowLevelSecurityApplied,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rowLevelSecurityApplied: pulumi.decodeInput(
        map['rowLevelSecurityApplied'],
        pulumi.decodeBool,
      ),
    );
  }
}
