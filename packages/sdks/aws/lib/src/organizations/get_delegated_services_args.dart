// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_delegated_services_get_delegated_services_args_doc}
/// Arguments for getDelegatedServices.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_delegated_services_get_delegated_services_args_doc}
class const GetDelegatedServicesArgs({
  /// Account ID number of a delegated administrator account in the organization.
  required final pulumi.Input<String> accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
    );
  }
}
