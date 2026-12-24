// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_filter.dart';

/// {@template pulumi_index_get_api_shield_operation_get_api_shield_operation_args_doc}
/// Arguments for getApiShieldOperation.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_operation_get_api_shield_operation_args_doc}
class const GetApiShieldOperationArgs({
  /// Add feature(s) to the results. The feature name that is given here corresponds to the resulting feature object. Have a look at the top-level object description for more details on the specific meaning.
  final pulumi.Input<List<String>?>? feature,
  final pulumi.Input<GetApiShieldOperationFilter?>? filter,

  /// UUID.
  final pulumi.Input<String?>? operationId,

  /// When true, includes OpenAPI schemas (both uploaded and learned) for the operation in the response. Due to the conversion overhead, this parameter is only supported on single-operation retrieval.
  final pulumi.Input<bool?>? withSchemas,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'feature': ?feature,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetApiShieldOperationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'operationId': ?operationId,
      'withSchemas': ?withSchemas,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      feature: pulumi.decodeOptionalInput(
        map['feature'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetApiShieldOperationFilter.fromMap,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      withSchemas: pulumi.decodeOptionalInput(
        map['withSchemas'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
