// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUserPoolClients.
class const GetUserPoolClientsResult({
  /// List of Cognito user pool client IDs.
  final List<String>? clientIds,

  /// List of Cognito user pool client names.
  final List<String>? clientNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIds': ?clientIds,
      'clientNames': ?clientNames,
      'id': ?id,
      'region': ?region,
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIds: pulumi.decodeOptional(
        map['clientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientNames: pulumi.decodeOptional(
        map['clientNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
    );
  }
}
