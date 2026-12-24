// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action_block_custom_response_response_header.dart';

class const WebAclDefaultActionBlockCustomResponse({
  /// References the response body that you want AWS WAF to return to the web request client. This must reference a `key` defined in a `customResponseBody` block of this resource.
  final pulumi.Input<String?>? customResponseBodyKey,

  /// HTTP status code to return to the client.
  required final pulumi.Input<int> responseCode,

  /// `responseHeader` blocks used to define the HTTP response headers added to the response. See `responseHeader` below for details.
  final pulumi.Input<
    List<WebAclDefaultActionBlockCustomResponseResponseHeader>?
  >?
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponseBodyKey': ?customResponseBodyKey,
      'responseCode': responseCode,
      'responseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclDefaultActionBlockCustomResponseResponseHeader>,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclDefaultActionBlockCustomResponseResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponseBodyKey: pulumi.decodeOptionalInput(
        map['customResponseBodyKey'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(map['responseCode'], pulumi.decodeInt),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclDefaultActionBlockCustomResponseResponseHeader.fromMap,
        ),
      ),
    );
  }
}
