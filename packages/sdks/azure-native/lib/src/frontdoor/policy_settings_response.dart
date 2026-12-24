// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_application_firewall_scrubbing_rules_response.dart';

/// Defines top-level WebApplicationFirewallPolicy configuration settings.
class const PolicySettingsResponse({
  /// Defines the Captcha cookie validity lifetime in minutes. This setting is only applicable to Premium_AzureFrontDoor. Value must be an integer between 5 and 1440 with the default value being 30.
  final pulumi.Input<int?>? captchaExpirationInMinutes,

  /// If the action type is block, customer can override the response body. The body must be specified in base64 encoding.
  final pulumi.Input<String?>? customBlockResponseBody,

  /// If the action type is block, customer can override the response status code.
  final pulumi.Input<int?>? customBlockResponseStatusCode,

  /// Describes if the policy is in enabled or disabled state. Defaults to Enabled if not specified.
  final pulumi.Input<String?>? enabledState,

  /// Defines the JavaScript challenge cookie validity lifetime in minutes. This setting is only applicable to Premium_AzureFrontDoor. Value must be an integer between 5 and 1440 with the default value being 30.
  final pulumi.Input<int?>? javascriptChallengeExpirationInMinutes,

  /// Describes if it is in detection mode or prevention mode at policy level.
  final pulumi.Input<String?>? mode,

  /// If action type is redirect, this field represents redirect URL for the client.
  final pulumi.Input<String?>? redirectUrl,

  /// Describes if policy managed rules will inspect the request body content.
  final pulumi.Input<String?>? requestBodyCheck,

  /// List of log scrubbing rules applied to the Web Application Firewall logs.
  final pulumi.Input<List<WebApplicationFirewallScrubbingRulesResponse>?>?
  scrubbingRules,

  /// State of the log scrubbing config. Default value is Enabled.
  final pulumi.Input<String?>? state,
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
            List<WebApplicationFirewallScrubbingRulesResponse>,
            List<Map<String, dynamic>>
          >(
            scrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFirewallScrubbingRulesResponse,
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
        pulumi.decodeString,
      ),
      javascriptChallengeExpirationInMinutes: pulumi.decodeOptionalInput(
        map['javascriptChallengeExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      requestBodyCheck: pulumi.decodeOptionalInput(
        map['requestBodyCheck'],
        pulumi.decodeString,
      ),
      scrubbingRules: pulumi.decodeOptionalInput(
        map['scrubbingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFirewallScrubbingRulesResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
