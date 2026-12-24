// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_auditmanager_organization_admin_account_registration_organization_admin_account_registration_args_doc}
/// The set of arguments for OrganizationAdminAccountRegistration.
/// {@endtemplate}
/// {@macro pulumi_auditmanager_organization_admin_account_registration_organization_admin_account_registration_args_doc}
class const OrganizationAdminAccountRegistrationArgs({
  /// Identifier for the organization administrator account.
  required final pulumi.Input<String> adminAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminAccountId': adminAccountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminAccountId: pulumi.decodeInput(
        map['adminAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
