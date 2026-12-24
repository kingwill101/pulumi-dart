// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_filter.dart';

/// {@template pulumi_index_get_ai_search_instance_get_ai_search_instance_args_doc}
/// Arguments for getAiSearchInstance.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_search_instance_get_ai_search_instance_args_doc}
class const GetAiSearchInstanceArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAiSearchInstanceFilter?>? filter,

  /// The ID of this resource.
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAiSearchInstanceFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
      'namespace': ?namespace,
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
        GetAiSearchInstanceFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
