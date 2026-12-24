// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloudforce_one_request_filter.dart';

/// {@template pulumi_index_get_cloudforce_one_request_get_cloudforce_one_request_args_doc}
/// Arguments for getCloudforceOneRequest.
/// {@endtemplate}
/// {@macro pulumi_index_get_cloudforce_one_request_get_cloudforce_one_request_args_doc}
class const GetCloudforceOneRequestArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetCloudforceOneRequestFilter?>? filter,

  /// UUID.
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetCloudforceOneRequestFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'requestId': ?requestId,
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
        GetCloudforceOneRequestFilter.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
