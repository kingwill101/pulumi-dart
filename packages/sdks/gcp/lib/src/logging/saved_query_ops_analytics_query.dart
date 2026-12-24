// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SavedQueryOpsAnalyticsQuery({
  /// A logs analytics SQL query, which generally follows BigQuery format.
  required final pulumi.Input<String> sqlQueryText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sqlQueryText': sqlQueryText};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sqlQueryText: pulumi.decodeInput(
        map['sqlQueryText'],
        pulumi.decodeString,
      ),
    );
  }
}
