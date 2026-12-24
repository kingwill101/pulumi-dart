// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Sql Script content.
class const GoogleCloudDataplexV1ContentSqlScriptResponse({
  /// Query Engine to be used for the Sql Query.
  required final pulumi.Input<String> engine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engine': engine};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(engine: pulumi.decodeInput(map['engine'], pulumi.decodeString));
  }
}
