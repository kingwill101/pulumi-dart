// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_field_response.dart';

/// The collection of request properties
class const WebTestPropertiesRequestResponse({
  /// Follow redirects for this web test.
  final pulumi.Input<bool?>? followRedirects,

  /// List of headers and their values to add to the WebTest call.
  final pulumi.Input<List<HeaderFieldResponse>?>? headers,

  /// Http verb to use for this web test.
  final pulumi.Input<String?>? httpVerb,

  /// Parse Dependent request for this WebTest.
  final pulumi.Input<bool?>? parseDependentRequests,

  /// Base64 encoded string body to send with this web test.
  final pulumi.Input<String?>? requestBody,

  /// Url location to test.
  final pulumi.Input<String?>? requestUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followRedirects': ?followRedirects,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderFieldResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  HeaderFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpVerb': ?httpVerb,
      'parseDependentRequests': ?parseDependentRequests,
      'requestBody': ?requestBody,
      'requestUrl': ?requestUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      followRedirects: pulumi.decodeOptionalInput(
        map['followRedirects'],
        pulumi.decodeBool,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HeaderFieldResponse.fromMap),
      ),
      httpVerb: pulumi.decodeOptionalInput(
        map['httpVerb'],
        pulumi.decodeString,
      ),
      parseDependentRequests: pulumi.decodeOptionalInput(
        map['parseDependentRequests'],
        pulumi.decodeBool,
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        pulumi.decodeString,
      ),
      requestUrl: pulumi.decodeOptionalInput(
        map['requestUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
