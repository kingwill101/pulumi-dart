// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rate_limit_match_header.dart';
import 'rate_limit_match_request.dart';
import 'rate_limit_match_response.dart';

class const RateLimitMatch({
  final pulumi.Input<List<RateLimitMatchHeader>?>? headers,
  final pulumi.Input<RateLimitMatchRequest?>? request,
  final pulumi.Input<RateLimitMatchResponse?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RateLimitMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  RateLimitMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            RateLimitMatchRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            RateLimitMatchResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, RateLimitMatchHeader.fromMap),
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        RateLimitMatchRequest.fromMap,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        RateLimitMatchResponse.fromMap,
      ),
    );
  }
}
