// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_default_organization_args_doc}
/// The set of arguments for DefaultOrganization.
/// {@endtemplate}
/// {@macro pulumi_api_default_organization_args_doc}
class const DefaultOrganizationArgs({
  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'orgName': orgName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
