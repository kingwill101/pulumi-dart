// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_header_match_type_networkservices_v1beta1.dart';

/// A match against a collection of headers.
class const GrpcRouteHeaderMatchNetworkservicesV1beta1({
  /// The key of the header.
  required final pulumi.Input<String> key,

  /// Optional. Specifies how to match against the value of the header. If not specified, a default value of EXACT is used.
  final pulumi.Input<GrpcRouteHeaderMatchTypeNetworkservicesV1beta1?>? type,

  /// The value of the header.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GrpcRouteHeaderMatchTypeNetworkservicesV1beta1,
            String
          >(type, (value) => value.wireValue),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GrpcRouteHeaderMatchTypeNetworkservicesV1beta1.fromValue,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
