// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_access_policy_response.dart';

/// Result data returned by getFactoryDataPlaneAccess.
class const GetFactoryDataPlaneAccessResult({
  /// Data Plane read only access token.
  final String? accessToken,

  /// Data Plane service base URL.
  final String? dataPlaneUrl,

  /// The user access policy.
  final UserAccessPolicyResponse? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'dataPlaneUrl': ?dataPlaneUrl,
      'policy': ?policy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      dataPlaneUrl: pulumi.decodeOptional(
        map['dataPlaneUrl'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeNullableObject(
        map['policy'],
        UserAccessPolicyResponse.fromMap,
      ),
    );
  }
}
