// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_pages_domains_get_pages_domains_args_doc}
/// Arguments for getPagesDomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_pages_domains_get_pages_domains_args_doc}
class const GetPagesDomainsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'projectName': projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
    );
  }
}
