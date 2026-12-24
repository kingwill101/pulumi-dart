// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_namespace_filter.dart';

/// {@template pulumi_index_get_ai_search_namespace_get_ai_search_namespace_args_doc}
/// Arguments for getAiSearchNamespace.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_search_namespace_get_ai_search_namespace_args_doc}
class const GetAiSearchNamespaceArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetAiSearchNamespaceFilter?>? filter,
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAiSearchNamespaceFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetAiSearchNamespaceFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
