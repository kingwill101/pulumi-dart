// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_organizations_access_organizations_access_args_doc}
/// The set of arguments for OrganizationsAccess.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_organizations_access_organizations_access_args_doc}
class const OrganizationsAccessArgs({
  /// Whether to enable AWS Organizations access.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
