// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by arnParse.
class const ArnParseResult({
  final String? accountId,
  final String? partition,
  final String? region,
  final String? resource,
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'partition': ?partition,
      'region': ?region,
      'resource': ?resource,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      partition: pulumi.decodeOptional(map['partition'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resource: pulumi.decodeOptional(map['resource'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
