// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_kv_namespace_filter.dart';

/// Result data returned by getWorkersKvNamespace.
class const GetWorkersKvNamespaceResult({
  /// ID of the Cloudflare account that owns the Workers KV namespaces.
  final String? accountId,
  final GetWorkersKvNamespaceFilter? filter,

  /// ID of the Workers KV namespace.
  final String? id,

  /// Specify the jurisdiction to restrict the KV namespace to durably store data within. Can only be set at namespace creation time.
  /// Available values: "eu", "fedramp", "us".
  final String? jurisdiction,

  /// The mode of the Workers KV namespace. Specify `instant` when creating a namespace to create a KV Instant namespace. Omit this field when creating a namespace to create a classic namespace. Currently, `instant` is the only supported explicit value.
  /// Available values: "instant".
  final String? mode,

  /// ID of the Workers KV namespace.
  final String? namespaceId,

  /// True if keys written on the URL will be URL-decoded before storing. For example, if set to "true", a key written on the URL as "%3F" will be stored as "?".
  final bool? supportsUrlEncoding,

  /// Human-readable string name for a Workers KV namespace.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'jurisdiction': ?jurisdiction,
      'mode': ?mode,
      'namespaceId': ?namespaceId,
      'supportsUrlEncoding': ?supportsUrlEncoding,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWorkersKvNamespaceFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      supportsUrlEncoding: pulumi.decodeOptional(
        map['supportsUrlEncoding'],
        pulumi.decodeBool,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
