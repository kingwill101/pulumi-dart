// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_advanced_options_config_json_custom_config.dart';

class const GetSecurityPolicyAdvancedOptionsConfig({
  /// Custom configuration to apply the JSON parsing. Only applicable when JSON parsing is set to STANDARD.
  required final pulumi.Input<
    List<GetSecurityPolicyAdvancedOptionsConfigJsonCustomConfig>
  >
  jsonCustomConfigs,

  /// JSON body parsing. Supported values include: "DISABLED", "STANDARD".
  required final pulumi.Input<String> jsonParsing,

  /// Logging level. Supported values include: "NORMAL", "VERBOSE".
  required final pulumi.Input<String> logLevel,

  /// The maximum request size chosen by the customer with Waf enabled. Values supported are "8KB", "16KB, "32KB", "48KB" and "64KB". Values are case insensitive.
  required final pulumi.Input<String> requestBodyInspectionSize,

  /// An optional list of case-insensitive request header names to use for resolving the callers client IP address.
  required final pulumi.Input<List<String>> userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfigs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyAdvancedOptionsConfigJsonCustomConfig>,
            List<Map<String, dynamic>>
          >(
            jsonCustomConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyAdvancedOptionsConfigJsonCustomConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jsonParsing': jsonParsing,
      'logLevel': logLevel,
      'requestBodyInspectionSize': requestBodyInspectionSize,
      'userIpRequestHeaders': userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfigs: pulumi.decodeInput(
        map['jsonCustomConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdvancedOptionsConfigJsonCustomConfig.fromMap,
        ),
      ),
      jsonParsing: pulumi.decodeInput(map['jsonParsing'], pulumi.decodeString),
      logLevel: pulumi.decodeInput(map['logLevel'], pulumi.decodeString),
      requestBodyInspectionSize: pulumi.decodeInput(
        map['requestBodyInspectionSize'],
        pulumi.decodeString,
      ),
      userIpRequestHeaders: pulumi.decodeInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
