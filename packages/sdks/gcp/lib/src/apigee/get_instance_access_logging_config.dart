// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceAccessLoggingConfig({
  /// Boolean flag that specifies whether the customer access log feature is enabled.
  required final pulumi.Input<bool> enabled,

  /// Ship the access log entries that match the statusCode defined in the filter.
  /// The statusCode is the only expected/supported filter field. (Ex: statusCode)
  /// The filter will parse it to the Common Expression Language semantics for expression
  /// evaluation to build the filter condition. (Ex: "filter": statusCode &gt;= 200 && statusCode &lt; 300 )
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'filter': filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
    );
  }
}
