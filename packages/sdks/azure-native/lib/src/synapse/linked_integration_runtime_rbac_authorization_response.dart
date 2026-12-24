// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The role based access control (RBAC) authorization type integration runtime.
class const LinkedIntegrationRuntimeRbacAuthorizationResponse({
  /// The authorization type for integration runtime sharing.
  /// Expected value is 'RBAC'.
  required final pulumi.Input<String> authorizationType,

  /// The resource identifier of the integration runtime to be shared.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': authorizationType,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
