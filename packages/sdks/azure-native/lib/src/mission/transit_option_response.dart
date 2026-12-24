// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transit_option_params_response.dart';

/// TransitOption Properties
class const TransitOptionResponse({
  /// Transit Option Params
  final pulumi.Input<TransitOptionParamsResponse?>? params,

  /// Transit Option Type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            TransitOptionParamsResponse,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        TransitOptionParamsResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
