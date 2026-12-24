// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_rate_limit_match_header.dart';
import 'get_rate_limit_match_request.dart';
import 'get_rate_limit_match_response.dart';

class const GetRateLimitMatch({
  required final pulumi.Input<List<GetRateLimitMatchHeader>> headers,
  required final pulumi.Input<GetRateLimitMatchRequest> request,
  required final pulumi.Input<GetRateLimitMatchResponse> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          pulumi.Input.mapInputValue<
            List<GetRateLimitMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRateLimitMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'request':
          pulumi.Input.mapInputValue<
            GetRateLimitMatchRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'response':
          pulumi.Input.mapInputValue<
            GetRateLimitMatchResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, GetRateLimitMatchHeader.fromMap),
      ),
      request: pulumi.decodeObjectInput(
        map['request'],
        GetRateLimitMatchRequest.fromMap,
      ),
      response: pulumi.decodeObjectInput(
        map['response'],
        GetRateLimitMatchResponse.fromMap,
      ),
    );
  }
}
