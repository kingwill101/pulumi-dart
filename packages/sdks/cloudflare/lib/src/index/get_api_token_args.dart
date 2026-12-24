// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_token_filter.dart';

/// {@template pulumi_index_get_api_token_get_api_token_args_doc}
/// Arguments for getApiToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_token_get_api_token_args_doc}
class const GetApiTokenArgs({
  final pulumi.Input<GetApiTokenFilter?>? filter,

  /// Token identifier tag.
  final pulumi.Input<String?>? tokenId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetApiTokenFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'tokenId': ?tokenId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetApiTokenFilter.fromMap,
      ),
      tokenId: pulumi.decodeOptionalInput(map['tokenId'], pulumi.decodeString),
    );
  }
}
