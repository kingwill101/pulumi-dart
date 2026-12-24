// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed instance's service principal configuration for a resource.
class const ServicePrincipalResponse({
  /// The Azure Active Directory application client id.
  required final pulumi.Input<String> clientId,

  /// The Azure Active Directory application object id.
  required final pulumi.Input<String> principalId,

  /// The Azure Active Directory tenant id.
  required final pulumi.Input<String> tenantId,

  /// Service principal type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
