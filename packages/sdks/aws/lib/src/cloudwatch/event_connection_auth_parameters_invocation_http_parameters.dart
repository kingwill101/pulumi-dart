// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_auth_parameters_invocation_http_parameters_body.dart';
import 'event_connection_auth_parameters_invocation_http_parameters_header.dart';
import 'event_connection_auth_parameters_invocation_http_parameters_query_string.dart';

class const EventConnectionAuthParametersInvocationHttpParameters({
  /// Contains additional body string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersInvocationHttpParametersBody>?
  >?
  bodies,

  /// Contains additional header parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersInvocationHttpParametersHeader>?
  >?
  headers,

  /// Contains additional query string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
  final pulumi.Input<
    List<EventConnectionAuthParametersInvocationHttpParametersQueryString>?
  >?
  queryStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventConnectionAuthParametersInvocationHttpParametersBody>,
            List<Map<String, dynamic>>
          >(
            bodies,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersInvocationHttpParametersBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventConnectionAuthParametersInvocationHttpParametersHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersInvocationHttpParametersHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EventConnectionAuthParametersInvocationHttpParametersQueryString
            >,
            List<Map<String, dynamic>>
          >(
            queryStrings,
            (value) =>
                pulumi.Input.encodeList<
                  EventConnectionAuthParametersInvocationHttpParametersQueryString,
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
          EventConnectionAuthParametersInvocationHttpParametersBody.fromMap,
        ),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          EventConnectionAuthParametersInvocationHttpParametersHeader.fromMap,
        ),
      ),
      queryStrings: pulumi.decodeOptionalInput(
        map['queryStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          EventConnectionAuthParametersInvocationHttpParametersQueryString
              .fromMap,
        ),
      ),
    );
  }
}
