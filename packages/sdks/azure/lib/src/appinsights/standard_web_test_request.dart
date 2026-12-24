// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_web_test_request_header.dart';

class const StandardWebTestRequest({
  /// The WebTest request body.
  final pulumi.Input<String?>? body,

  /// Should the following of redirects be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? followRedirectsEnabled,

  /// One or more `header` blocks as defined above.
  final pulumi.Input<List<StandardWebTestRequestHeader>?>? headers,

  /// Which HTTP verb to use for the call. Options are 'GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'HEAD', and 'OPTIONS'. Defaults to `GET`.
  final pulumi.Input<String?>? httpVerb,

  /// Should the parsing of dependend requests be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? parseDependentRequestsEnabled,

  /// The WebTest request URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'followRedirectsEnabled': ?followRedirectsEnabled,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardWebTestRequestHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  StandardWebTestRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpVerb': ?httpVerb,
      'parseDependentRequestsEnabled': ?parseDependentRequestsEnabled,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      followRedirectsEnabled: pulumi.decodeOptionalInput(
        map['followRedirectsEnabled'],
        pulumi.decodeBool,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          StandardWebTestRequestHeader.fromMap,
        ),
      ),
      httpVerb: pulumi.decodeOptionalInput(
        map['httpVerb'],
        pulumi.decodeString,
      ),
      parseDependentRequestsEnabled: pulumi.decodeOptionalInput(
        map['parseDependentRequestsEnabled'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
