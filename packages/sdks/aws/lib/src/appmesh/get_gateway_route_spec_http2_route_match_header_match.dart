// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_route_spec_http2_route_match_header_match_range.dart';

class const GetGatewayRouteSpecHttp2RouteMatchHeaderMatch({
  required final pulumi.Input<String> exact,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<
    List<GetGatewayRouteSpecHttp2RouteMatchHeaderMatchRange>
  >
  ranges,
  required final pulumi.Input<String> regex,
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exact': exact,
      'prefix': prefix,
      'ranges':
          pulumi.Input.mapInputValue<
            List<GetGatewayRouteSpecHttp2RouteMatchHeaderMatchRange>,
            List<Map<String, dynamic>>
          >(
            ranges,
            (value) =>
                pulumi.Input.encodeList<
                  GetGatewayRouteSpecHttp2RouteMatchHeaderMatchRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regex': regex,
      'suffix': suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeInput(map['exact'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      ranges: pulumi.decodeInput(
        map['ranges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGatewayRouteSpecHttp2RouteMatchHeaderMatchRange.fromMap,
        ),
      ),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
