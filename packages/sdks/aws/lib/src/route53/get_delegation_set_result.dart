// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDelegationSet.
class const GetDelegationSetResult({
  /// ARN of the Delegation Set.
  final String? arn,

  /// Caller Reference of the delegation set.
  final String? callerReference,
  final String? id,

  /// List of DNS name servers for the delegation set.
  final List<String>? nameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'id': ?id,
      'nameServers': ?nameServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptional(
        map['callerReference'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
