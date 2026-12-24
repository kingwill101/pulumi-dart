// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Setting indicating whether the service has a managed identity associated with it.
class const ServicesResourceResponseIdentity({
  /// The principal ID of the resource identity.
  required final pulumi.Input<String> principalId,

  /// The tenant ID of the resource.
  required final pulumi.Input<String> tenantId,

  /// Type of identity being specified, currently SystemAssigned and None are allowed.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
