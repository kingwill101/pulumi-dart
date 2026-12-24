// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transit_option_params.dart';

/// TransitOption Properties
class const TransitOption({
  /// Transit Option Params
  final pulumi.Input<TransitOptionParams?>? params,

  /// Transit Option Type.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            TransitOptionParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        TransitOptionParams.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
