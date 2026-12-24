// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_rule_match_header.dart';
import 'grpc_route_rule_match_method.dart';

class const GrpcRouteRuleMatch({
  /// Specifies a list of HTTP request headers to match against.
  /// Structure is documented below.
  final pulumi.Input<List<GrpcRouteRuleMatchHeader>?>? headers,

  /// A gRPC method to match against. If this field is empty or omitted, will match all methods.
  /// Structure is documented below.
  final pulumi.Input<GrpcRouteRuleMatchMethod?>? method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrpcRouteRuleMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GrpcRouteRuleMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method':
          ?pulumi.Input.mapOptionalInputValue<
            GrpcRouteRuleMatchMethod,
            Map<String, dynamic>
          >(method, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, GrpcRouteRuleMatchHeader.fromMap),
      ),
      method: pulumi.decodeOptionalObjectInput(
        map['method'],
        GrpcRouteRuleMatchMethod.fromMap,
      ),
    );
  }
}
