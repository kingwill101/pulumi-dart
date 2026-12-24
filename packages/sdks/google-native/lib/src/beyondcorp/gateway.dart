// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_type.dart';

/// Gateway represents a user facing component that serves as an entrance to enable connectivity.
class const Gateway({
  /// The type of hosting used by the gateway.
  required final pulumi.Input<GatewayType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': pulumi.Input.mapInputValue<GatewayType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumInput(map['type'], GatewayType.fromValue),
    );
  }
}
