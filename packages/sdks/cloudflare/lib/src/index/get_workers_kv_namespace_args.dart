// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_kv_namespace_filter.dart';

/// {@template pulumi_index_get_workers_kv_namespace_get_workers_kv_namespace_args_doc}
/// Arguments for getWorkersKvNamespace.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_kv_namespace_get_workers_kv_namespace_args_doc}
class const GetWorkersKvNamespaceArgs({
  /// ID of the Cloudflare account that owns the Workers KV namespaces.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetWorkersKvNamespaceFilter?>? filter,

  /// ID of the Workers KV namespace.
  final pulumi.Input<String?>? namespaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetWorkersKvNamespaceFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'namespaceId': ?namespaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetWorkersKvNamespaceFilter.fromMap,
      ),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
