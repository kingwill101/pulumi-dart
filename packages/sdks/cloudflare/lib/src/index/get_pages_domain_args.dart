// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_pages_domain_get_pages_domain_args_doc}
/// Arguments for getPagesDomain.
/// {@endtemplate}
/// {@macro pulumi_index_get_pages_domain_get_pages_domain_args_doc}
class const GetPagesDomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  required final pulumi.Input<String> domainName,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domainName': domainName,
      'projectName': projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
    );
  }
}
