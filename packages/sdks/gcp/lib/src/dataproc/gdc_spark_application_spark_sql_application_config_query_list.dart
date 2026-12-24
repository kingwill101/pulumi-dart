// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GdcSparkApplicationSparkSqlApplicationConfigQueryList({
  /// The queries to run.
  required final pulumi.Input<List<String>> queries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'queries': queries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queries: pulumi.decodeInput(
        map['queries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
