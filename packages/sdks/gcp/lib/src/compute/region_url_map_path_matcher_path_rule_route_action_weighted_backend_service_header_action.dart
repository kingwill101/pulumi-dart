// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_url_map_path_matcher_path_rule_route_action_weighted_backend_service_header_action_request_headers_to_add.dart';
import 'region_url_map_path_matcher_path_rule_route_action_weighted_backend_service_header_action_response_headers_to_add.dart';

class const RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderAction({
  /// Headers to add to a matching request before forwarding the request to the backendService.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionRequestHeadersToAdd
    >?
  >?
  requestHeadersToAdds,

  /// A list of header names for headers that need to be removed from the request before forwarding the request to the backendService.
  final pulumi.Input<List<String>?>? requestHeadersToRemoves,

  /// Headers to add the response before sending the response back to the client.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionResponseHeadersToAdd
    >?
  >?
  responseHeadersToAdds,

  /// A list of header names for headers that need to be removed from the response before sending the response back to the client.
  final pulumi.Input<List<String>?>? responseHeadersToRemoves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionRequestHeadersToAdd
            >,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionRequestHeadersToAdd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeadersToRemoves': ?requestHeadersToRemoves,
      'responseHeadersToAdds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionResponseHeadersToAdd
            >,
            List<Map<String, dynamic>>
          >(
            responseHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionResponseHeadersToAdd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeadersToRemoves': ?responseHeadersToRemoves,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdds: pulumi.decodeOptionalInput(
        map['requestHeadersToAdds'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionRequestHeadersToAdd
              .fromMap,
        ),
      ),
      requestHeadersToRemoves: pulumi.decodeOptionalInput(
        map['requestHeadersToRemoves'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeadersToAdds: pulumi.decodeOptionalInput(
        map['responseHeadersToAdds'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionUrlMapPathMatcherPathRuleRouteActionWeightedBackendServiceHeaderActionResponseHeadersToAdd
              .fromMap,
        ),
      ),
      responseHeadersToRemoves: pulumi.decodeOptionalInput(
        map['responseHeadersToRemoves'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
