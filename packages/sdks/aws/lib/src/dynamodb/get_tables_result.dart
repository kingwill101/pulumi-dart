// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTables.
class const GetTablesResult({
  /// A list of all the DynamoDB table names found.
  final List<String>? names,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'names': ?names, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
