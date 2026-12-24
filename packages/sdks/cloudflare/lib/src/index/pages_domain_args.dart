// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_pages_domain_pages_domain_args_doc}
/// The set of arguments for PagesDomain.
/// {@endtemplate}
/// {@macro pulumi_index_pages_domain_pages_domain_args_doc}
class const PagesDomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  required final pulumi.Input<String> name,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'projectName': projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
    );
  }
}
