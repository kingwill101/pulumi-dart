// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_advanced_options_config_json_custom_config_compute_v1.dart';
import 'security_policy_advanced_options_config_json_parsing_compute_v1.dart';
import 'security_policy_advanced_options_config_log_level_compute_v1.dart';

class const SecurityPolicyAdvancedOptionsConfigComputeV1({
  /// Custom configuration to apply the JSON parsing. Only applicable when json_parsing is set to STANDARD.
  final pulumi.Input<
    SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeV1?
  >?
  jsonCustomConfig,
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigJsonParsingComputeV1?>?
  jsonParsing,
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1?>?
  logLevel,

  /// An optional list of case-insensitive request header names to use for resolving the callers client IP address.
  final pulumi.Input<List<String>?>? userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeV1,
            Map<String, dynamic>
          >(jsonCustomConfig, (value) => value.toMap()),
      'jsonParsing':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonParsingComputeV1,
            String
          >(jsonParsing, (value) => value.wireValue),
      'logLevel':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1,
            String
          >(logLevel, (value) => value.wireValue),
      'userIpRequestHeaders': ?userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfig: pulumi.decodeOptionalObjectInput(
        map['jsonCustomConfig'],
        SecurityPolicyAdvancedOptionsConfigJsonCustomConfigComputeV1.fromMap,
      ),
      jsonParsing: pulumi.decodeEnumOptionalInput(
        map['jsonParsing'],
        SecurityPolicyAdvancedOptionsConfigJsonParsingComputeV1.fromValue,
      ),
      logLevel: pulumi.decodeEnumOptionalInput(
        map['logLevel'],
        SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1.fromValue,
      ),
      userIpRequestHeaders: pulumi.decodeOptionalInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
