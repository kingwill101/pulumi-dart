// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_token_filter.dart';

/// {@template pulumi_index_get_ai_search_token_get_ai_search_token_args_doc}
/// Arguments for getAiSearchToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_search_token_get_ai_search_token_args_doc}
class const GetAiSearchTokenArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAiSearchTokenFilter?>? filter,

  /// The ID of this resource.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAiSearchTokenFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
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
        GetAiSearchTokenFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
