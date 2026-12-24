// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines contents of a web application firewall global configuration
class const PolicySettingsResponse({
  /// If the action type is block, customer can override the response body. The body must be specified in base64 encoding.
  final pulumi.Input<String?>? defaultCustomBlockResponseBody,

  /// If the action type is block, this field defines the default customer overridable http response status code.
  final pulumi.Input<double?>? defaultCustomBlockResponseStatusCode,

  /// If action type is redirect, this field represents the default redirect URL for the client.
  final pulumi.Input<String?>? defaultRedirectUrl,

  /// describes if the policy is in enabled state or disabled state
  final pulumi.Input<String?>? enabledState,

  /// Describes if it is in detection mode or prevention mode at policy level.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultCustomBlockResponseBody': ?defaultCustomBlockResponseBody,
      'defaultCustomBlockResponseStatusCode':
          ?defaultCustomBlockResponseStatusCode,
      'defaultRedirectUrl': ?defaultRedirectUrl,
      'enabledState': ?enabledState,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultCustomBlockResponseBody: pulumi.decodeOptionalInput(
        map['defaultCustomBlockResponseBody'],
        pulumi.decodeString,
      ),
      defaultCustomBlockResponseStatusCode: pulumi.decodeOptionalInput(
        map['defaultCustomBlockResponseStatusCode'],
        pulumi.decodeNumber,
      ),
      defaultRedirectUrl: pulumi.decodeOptionalInput(
        map['defaultRedirectUrl'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
