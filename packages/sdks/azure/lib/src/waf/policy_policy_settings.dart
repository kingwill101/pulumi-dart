// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_policy_settings_log_scrubbing.dart';

class const PolicyPolicySettings({
  /// Describes if the policy is in enabled state or disabled state. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Whether the firewall should block a request with upload size greater then `fileUploadLimitInMb`.
  final pulumi.Input<bool?>? fileUploadEnforcement,

  /// The File Upload Limit in MB. Accepted values are in the range `1` to `4000`. Defaults to `100`.
  final pulumi.Input<int?>? fileUploadLimitInMb,

  /// Specifies the JavaScript challenge cookie validity lifetime in minutes. The user is challenged after the lifetime expires. Accepted values are in the range `5` to `1440`. Defaults to `30`.
  final pulumi.Input<int?>? jsChallengeCookieExpirationInMinutes,

  /// One `logScrubbing` block as defined below.
  final pulumi.Input<PolicyPolicySettingsLogScrubbing?>? logScrubbing,

  /// The Maximum Request Body Size in KB. Accepted values are in the range `8` to `2000`. Defaults to `128`.
  final pulumi.Input<int?>? maxRequestBodySizeInKb,

  /// Describes if it is in detection mode or prevention mode at the policy level. Valid values are `Detection` and `Prevention`. Defaults to `Prevention`.
  final pulumi.Input<String?>? mode,

  /// Is Request Body Inspection enabled? Defaults to `true`.
  final pulumi.Input<bool?>? requestBodyCheck,

  /// Whether the firewall should block a request with body size greater then `maxRequestBodySizeInKb`. Defaults to `true`.
  final pulumi.Input<bool?>? requestBodyEnforcement,

  /// Specifies the maximum request body inspection limit in KB for the Web Application Firewall. Defaults to `128`.
  final pulumi.Input<int?>? requestBodyInspectLimitInKb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'fileUploadEnforcement': ?fileUploadEnforcement,
      'fileUploadLimitInMb': ?fileUploadLimitInMb,
      'jsChallengeCookieExpirationInMinutes':
          ?jsChallengeCookieExpirationInMinutes,
      'logScrubbing':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPolicySettingsLogScrubbing,
            Map<String, dynamic>
          >(logScrubbing, (value) => value.toMap()),
      'maxRequestBodySizeInKb': ?maxRequestBodySizeInKb,
      'mode': ?mode,
      'requestBodyCheck': ?requestBodyCheck,
      'requestBodyEnforcement': ?requestBodyEnforcement,
      'requestBodyInspectLimitInKb': ?requestBodyInspectLimitInKb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fileUploadEnforcement: pulumi.decodeOptionalInput(
        map['fileUploadEnforcement'],
        pulumi.decodeBool,
      ),
      fileUploadLimitInMb: pulumi.decodeOptionalInput(
        map['fileUploadLimitInMb'],
        pulumi.decodeInt,
      ),
      jsChallengeCookieExpirationInMinutes: pulumi.decodeOptionalInput(
        map['jsChallengeCookieExpirationInMinutes'],
        pulumi.decodeInt,
      ),
      logScrubbing: pulumi.decodeOptionalObjectInput(
        map['logScrubbing'],
        PolicyPolicySettingsLogScrubbing.fromMap,
      ),
      maxRequestBodySizeInKb: pulumi.decodeOptionalInput(
        map['maxRequestBodySizeInKb'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      requestBodyCheck: pulumi.decodeOptionalInput(
        map['requestBodyCheck'],
        pulumi.decodeBool,
      ),
      requestBodyEnforcement: pulumi.decodeOptionalInput(
        map['requestBodyEnforcement'],
        pulumi.decodeBool,
      ),
      requestBodyInspectLimitInKb: pulumi.decodeOptionalInput(
        map['requestBodyInspectLimitInKb'],
        pulumi.decodeInt,
      ),
    );
  }
}
