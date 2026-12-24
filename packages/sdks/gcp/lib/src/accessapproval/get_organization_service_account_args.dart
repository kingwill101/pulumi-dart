// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accessapproval_get_organization_service_account_get_organization_service_account_args_doc}
/// Arguments for getOrganizationServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_accessapproval_get_organization_service_account_get_organization_service_account_args_doc}
class const GetOrganizationServiceAccountArgs({
  /// The organization ID the service account was created for.
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organizationId': organizationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
