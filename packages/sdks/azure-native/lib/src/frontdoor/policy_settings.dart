// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_application_firewall_scrubbing_rules.dart';

/// Defines top-level WebApplicationFirewallPolicy configuration settings.
class const PolicySettings({
  /// Defines the Captcha cookie validity lifetime in minutes. This setting is only applicable to Premium_AzureFrontDoor. Value must be an integer between 5 and 1440 with the default value being 30.
  final pulumi.Input<int?>? captchaExpirationInMinutes,

  /// If the action type is block, customer can override the response body. The body must be specified in base64 encoding.
  final pulumi.Input<String?>? customBlockResponseBody,

  /// If the action type is block, customer can override the response status code.
  final pulumi.Input<int?>? customBlockResponseStatusCode,

  /// Describes if the policy is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<dynamic>? enabledState,

  /// Defines the JavaScript challenge cookie validity lifetime in minutes. This setting is only applicable to Premium_AzureFrontDoor. Value must be an integer between 5 and 1440 with the default value being 30.
  final pulumi.Input<int?>? javascriptChallengeExpirationInMinutes,

  /// Describes if it is in detection mode or prevention mode at policy level.
  final pulumi.Input<dynamic>? mode,

  /// If action type is redirect, this field represents redirect URL for the client.
  final pulumi.Input<String?>? redirectUrl,

  /// Describes if policy managed rules will inspect the request body content.
  final pulumi.Input<dynamic>? requestBodyCheck,

  /// List of log scrubbing rules applied to the Web Application Firewall logs.
  final pulumi.Input<List<WebApplicationFirewallScrubbingRules>?>?
  scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captchaExpirationInMinutes': ?captchaExpirationInMinutes,
      'customBlockResponseBody': ?customBlockResponseBody,
      'customBlockResponseStatusCode': ?customBlockResponseStatusCode,
      'enabledState': ?enabledState,
      'javascriptChallengeExpirationInMinutes':
          ?javascriptChallengeExpirationInMinutes,
      'mode': ?mode,
      'redirectUrl': ?redirectUrl,
      'requestBodyCheck': ?requestBodyCheck,
      'scrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFirewallScrubbingRules>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFirewallScrubbingRules,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captchaExpirationInMinutes: pulumi.decodeOptionalInput(
        map['captchaExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      customBlockResponseBody: pulumi.decodeOptionalInput(
        map['customBlockResponseBody'],
        pulumi.decodeString,
      ),
      customBlockResponseStatusCode: pulumi.decodeOptionalInput(
        map['customBlockResponseStatusCode'],
        pulumi.decodeInt,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      javascriptChallengeExpirationInMinutes: pulumi.decodeOptionalInput(
        map['javascriptChallengeExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      requestBodyCheck: pulumi.decodeOptionalInput(
        map['requestBodyCheck'],
        (value) => value,
      ),
      scrubbingRules: pulumi.decodeOptionalInput(
        map['scrubbingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFirewallScrubbingRules.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
