// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_delegated_administrator_delegated_administrator_args_doc}
/// The set of arguments for DelegatedAdministrator.
/// {@endtemplate}
/// {@macro pulumi_organizations_delegated_administrator_delegated_administrator_args_doc}
class const DelegatedAdministratorArgs({
  /// Account ID number of the member account in the organization to register as a delegated administrator.
  required final pulumi.Input<String> accountId,

  /// Service principal of the AWS service for which you want to make the member account a delegated administrator.
  required final pulumi.Input<String> servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'servicePrincipal': servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeInput(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
