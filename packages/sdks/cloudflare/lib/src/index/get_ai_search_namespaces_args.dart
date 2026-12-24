// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ai_search_namespaces_get_ai_search_namespaces_args_doc}
/// Arguments for getAiSearchNamespaces.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_search_namespaces_get_ai_search_namespaces_args_doc}
class const GetAiSearchNamespacesArgs({
  required final pulumi.Input<String> accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter namespaces whose name or description contains this string (case-insensitive).
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'maxItems': ?maxItems,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
