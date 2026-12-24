// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_auth_parameters_oauth_oauth_http_parameters_body.dart';
import 'event_connection_auth_parameters_oauth_oauth_http_parameters_header.dart';
import 'event_connection_auth_parameters_oauth_oauth_http_parameters_query_string.dart';

class const EventConnectionAuthParametersOauthOauthHttpParameters({
  /// Contains additional body string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersOauthOauthHttpParametersBody>?
  >?
  bodies,

  /// Contains additional header parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersOauthOauthHttpParametersHeader>?
  >?
  headers,

  /// Contains additional query string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersOauthOauthHttpParametersQueryString>?
  >?
  queryStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventConnectionAuthParametersOauthOauthHttpParametersBody>,
            List<Map<String, dynamic>>
          >(
            bodies,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersOauthOauthHttpParametersBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventConnectionAuthParametersOauthOauthHttpParametersHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersOauthOauthHttpParametersHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EventConnectionAuthParametersOauthOauthHttpParametersQueryString
            >,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersOauthOauthHttpParametersQueryString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodies: pulumi.decodeOptionalInput(
        map['bodies'],
        (value) => pulumi.decodeObjectList(
          value,
          EventConnectionAuthParametersOauthOauthHttpParametersBody.fromMap,
        ),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          EventConnectionAuthParametersOauthOauthHttpParametersHeader.fromMap,
        ),
      ),
      queryStrings: pulumi.decodeOptionalInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          EventConnectionAuthParametersOauthOauthHttpParametersQueryString
              .fromMap,
        ),
      ),
    );
  }
}
