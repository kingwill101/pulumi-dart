// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_advanced_options_config_json_custom_config.dart';
import 'security_policy_advanced_options_config_json_parsing.dart';
import 'security_policy_advanced_options_config_log_level.dart';

class const SecurityPolicyAdvancedOptionsConfig({
  /// Custom configuration to apply the JSON parsing. Only applicable when json_parsing is set to STANDARD.
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigJsonCustomConfig?>?
  jsonCustomConfig,
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigJsonParsing?>?
  jsonParsing,
  final pulumi.Input<SecurityPolicyAdvancedOptionsConfigLogLevel?>? logLevel,

  /// An optional list of case-insensitive request header names to use for resolving the callers client IP address.
  final pulumi.Input<List<String>?>? userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonCustomConfig,
            Map<String, dynamic>
          >(jsonCustomConfig, (value) => value.toMap()),
      'jsonParsing':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigJsonParsing,
            String
          >(jsonParsing, (value) => value.wireValue),
      'logLevel':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdvancedOptionsConfigLogLevel,
            String
          >(logLevel, (value) => value.wireValue),
      'userIpRequestHeaders': ?userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfig: pulumi.decodeOptionalObjectInput(
        map['jsonCustomConfig'],
        SecurityPolicyAdvancedOptionsConfigJsonCustomConfig.fromMap,
      ),
      jsonParsing: pulumi.decodeEnumOptionalInput(
        map['jsonParsing'],
        SecurityPolicyAdvancedOptionsConfigJsonParsing.fromValue,
      ),
      logLevel: pulumi.decodeEnumOptionalInput(
        map['logLevel'],
        SecurityPolicyAdvancedOptionsConfigLogLevel.fromValue,
      ),
      userIpRequestHeaders: pulumi.decodeOptionalInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
