// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ai_search_instances_get_ai_search_instances_args_doc}
/// Arguments for getAiSearchInstances.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_search_instances_get_ai_search_instances_args_doc}
class const GetAiSearchInstancesArgs({
  final pulumi.Input<String?>? accountId,

  /// Return only instances with this exact Search for Agents hostname (case-insensitive).
  final pulumi.Input<String?>? hostname,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? namespace,

  /// Field to order results by.
  /// Available values: "createdAt".
  final pulumi.Input<String?>? orderBy,

  /// Order direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? orderByDirection,

  /// Filter instances whose id contains this string (case-insensitive).
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'hostname': ?hostname,
      'maxItems': ?maxItems,
      'namespace': ?namespace,
      'orderBy': ?orderBy,
      'orderByDirection': ?orderByDirection,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      orderByDirection: pulumi.decodeOptionalInput(
        map['orderByDirection'],
        pulumi.decodeString,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
