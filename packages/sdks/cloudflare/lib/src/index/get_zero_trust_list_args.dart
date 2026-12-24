// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_list_filter.dart';

/// {@template pulumi_index_get_zero_trust_list_get_zero_trust_list_args_doc}
/// Arguments for getZeroTrustList.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_list_get_zero_trust_list_args_doc}
class const GetZeroTrustListArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustListFilter?>? filter,
  final pulumi.Input<String?>? listId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustListFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'listId': ?listId,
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
        GetZeroTrustListFilter.fromMap,
      ),
      listId: pulumi.decodeOptionalInput(map['listId'], pulumi.decodeString),
    );
  }
}
