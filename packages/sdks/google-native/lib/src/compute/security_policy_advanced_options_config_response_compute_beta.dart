// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_advanced_options_config_json_custom_config_response_compute_beta.dart';

class const SecurityPolicyAdvancedOptionsConfigResponseComputeBeta({
  /// Custom configuration to apply the JSON parsing. Only applicable when json_parsing is set to STANDARD.
  required final pulumi.Input<
    SecurityPolicyAdvancedOptionsConfigJsonCustomConfigResponseComputeBeta
  >
  jsonCustomConfig,
  required final pulumi.Input<String> jsonParsing,
  required final pulumi.Input<String> logLevel,

  /// An optional list of case-insensitive request header names to use for resolving the callers client IP address.
  required final pulumi.Input<List<String>> userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonCustomConfigResponseComputeBeta,
            Map<String, dynamic>
          >(jsonCustomConfig, (value) => value.toMap()),
      'jsonParsing': jsonParsing,
      'logLevel': logLevel,
      'userIpRequestHeaders': userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfig: pulumi.decodeObjectInput(
        map['jsonCustomConfig'],
        SecurityPolicyAdvancedOptionsConfigJsonCustomConfigResponseComputeBeta
            .fromMap,
      ),
      jsonParsing: pulumi.decodeInput(map['jsonParsing'], pulumi.decodeString),
      logLevel: pulumi.decodeInput(map['logLevel'], pulumi.decodeString),
      userIpRequestHeaders: pulumi.decodeInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
