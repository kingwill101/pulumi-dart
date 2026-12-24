// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity attributes of a lab user.
class const UserIdentityResponse({
  /// Set to the app Id of the client JWT making the request.
  final pulumi.Input<String?>? appId,

  /// Set to the object Id of the client JWT making the request. Not all users have object Id. For CSP (reseller) scenarios for example, object Id is not available.
  final pulumi.Input<String?>? objectId,

  /// Set to the principal Id of the client JWT making the request. Service principal will not have the principal Id.
  final pulumi.Input<String?>? principalId,

  /// Set to the principal name / UPN of the client JWT making the request.
  final pulumi.Input<String?>? principalName,

  /// Set to the tenant ID of the client JWT making the request.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'objectId': ?objectId,
      'principalId': ?principalId,
      'principalName': ?principalName,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalName: pulumi.decodeOptionalInput(
        map['principalName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
