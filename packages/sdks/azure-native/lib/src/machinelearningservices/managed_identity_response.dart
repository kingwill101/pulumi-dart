// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity configuration.
class const ManagedIdentityResponse({
  /// Specifies a user-assigned identity by client ID. For system-assigned, do not set this field.
  final pulumi.Input<String?>? clientId,

  /// Enum to determine identity framework.
  /// Expected value is 'Managed'.
  required final pulumi.Input<String> identityType,

  /// Specifies a user-assigned identity by object ID. For system-assigned, do not set this field.
  final pulumi.Input<String?>? objectId,

  /// Specifies a user-assigned identity by ARM resource ID. For system-assigned, do not set this field.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'identityType': identityType,
      'objectId': ?objectId,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      identityType: pulumi.decodeInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
