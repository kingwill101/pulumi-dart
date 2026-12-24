// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_advanced_options_config_json_custom_config_compute_beta.dart';
import 'security_policy_advanced_options_config_json_parsing_compute_beta.dart';
import 'security_policy_advanced_options_config_log_level_compute_beta.dart';

class const SecurityPolicyAdvancedOptionsConfigComputeBeta({
  /// Custom configuration to apply the JSON parsing. Only applicable when json_parsing is set to STANDARD.
  final pulumi.Input<
    SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeBeta?
  >?
  jsonCustomConfig,
  final pulumi.Input<
    SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta?
  >?
  jsonParsing,
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta?>?
  logLevel,

  /// An optional list of case-insensitive request header names to use for resolving the callers client IP address.
  final pulumi.Input<List<String>?>? userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeBeta,
            Map<String, dynamic>
          >(jsonCustomConfig, (value) => value.toMap()),
      'jsonParsing':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta,
            String
          >(jsonParsing, (value) => value.wireValue),
      'logLevel':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta,
            String
          >(logLevel, (value) => value.wireValue),
      'userIpRequestHeaders': ?userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfig: pulumi.decodeOptionalObjectInput(
        map['jsonCustomConfig'],
        SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeBeta.fromMap,
      ),
      jsonParsing: pulumi.decodeEnumOptionalInput(
        map['jsonParsing'],
        SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta.fromValue,
      ),
      logLevel: pulumi.decodeEnumOptionalInput(
        map['logLevel'],
        SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta.fromValue,
      ),
      userIpRequestHeaders: pulumi.decodeOptionalInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
