// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_filter.dart';

/// {@template pulumi_index_get_ai_gateway_get_ai_gateway_args_doc}
/// Arguments for getAiGateway.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_gateway_get_ai_gateway_args_doc}
class const GetAiGatewayArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAiGatewayFilter?>? filter,

  /// Unique identifier of the AI Gateway within the account.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAiGatewayFilter,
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
        GetAiGatewayFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
