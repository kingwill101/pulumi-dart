// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_associated_tenant_args_doc}
/// Arguments for getAssociatedTenant.
/// {@endtemplate}
/// {@macro pulumi_billing_get_associated_tenant_args_doc}
class const GetAssociatedTenantArgs({
  /// The ID that uniquely identifies a tenant.
  required final pulumi.Input<String> associatedTenantName,

  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedTenantName': associatedTenantName,
      'billingAccountName': billingAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedTenantName: pulumi.decodeInput(
        map['associatedTenantName'],
        pulumi.decodeString,
      ),
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
