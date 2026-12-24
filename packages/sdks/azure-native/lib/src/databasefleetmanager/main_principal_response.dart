// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A main principal.
class const MainPrincipalResponse({
  /// Application Id of the main principal.
  final pulumi.Input<String?>? applicationId,

  /// Login name of the main principal.
  final pulumi.Input<String?>? login,

  /// Object Id of the main principal.
  final pulumi.Input<String?>? objectId,

  /// Principal type of the main principal.
  final pulumi.Input<String?>? principalType,

  /// Tenant Id of the main principal.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'login': ?login,
      'objectId': ?objectId,
      'principalType': ?principalType,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
