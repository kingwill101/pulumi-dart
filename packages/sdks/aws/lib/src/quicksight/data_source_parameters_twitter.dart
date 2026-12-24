// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersTwitter({
  /// Maximum number of rows to query.
  required final pulumi.Input<int> maxRows,

  /// Twitter query to retrieve the data.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRows': maxRows, 'query': query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRows: pulumi.decodeInput(map['maxRows'], pulumi.decodeInt),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
    );
  }
}
