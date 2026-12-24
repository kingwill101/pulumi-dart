// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type representing an identity assignment
class const AssignedIdentityResponse({
  /// The client ID of the identity.
  required final pulumi.Input<String> clientId,

  /// Specifies the kind of Entra identity described by this object.
  required final pulumi.Input<String> kind,

  /// The principal ID of the identity.
  required final pulumi.Input<String> principalId,

  /// Represents the provisioning state of an identity resource.
  required final pulumi.Input<String> provisioningState,

  /// The subject of this identity assignment.
  final pulumi.Input<String?>? subject,

  /// The tenant ID of the identity.
  required final pulumi.Input<String> tenantId,

  /// Enumeration of identity types, from the perspective of management.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'kind': kind,
      'principalId': principalId,
      'provisioningState': provisioningState,
      'subject': ?subject,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
