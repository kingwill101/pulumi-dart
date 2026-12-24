// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_advanced_options_config_json_custom_config.dart';

class const OrganizationSecurityPolicyAdvancedOptionsConfig({
  /// Custom JSON parsing configurations.
  /// Structure is documented below.
  final pulumi.Input<
    OrganizationSecurityPolicyAdvancedOptionsConfigJsonCustomConfig?
  >?
  jsonCustomConfig,

  /// JSON body parsing. Supported values include: "DISABLED", "STANDARD", "STANDARD_WITH_GRAPHQL".
  /// Possible values are: `DISABLED`, `STANDARD`, `STANDARD_WITH_GRAPHQL`.
  final pulumi.Input<String?>? jsonParsing,

  /// Logging level. Supported values include: "NORMAL", "VERBOSE".
  /// Possible values are: `NORMAL`, `VERBOSE`.
  final pulumi.Input<String?>? logLevel,

  /// The maximum request size chosen by the customer with Waf enabled. Values supported are "8KB", "16KB", "32KB", "48KB" and "64KB".
  /// Values are case insensitive.
  /// Possible values are: `8KB`, `16KB`, `32KB`, `48KB`, `64KB`.
  final pulumi.Input<String?>? requestBodyInspectionSize,

  /// An optional list of case-insensitive request header names to use for resolving the client source IP address.
  final pulumi.Input<List<String>?>? userIpRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonCustomConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationSecurityPolicyAdvancedOptionsConfigJsonCustomConfig,
            Map<String, dynamic>
          >(jsonCustomConfig, (value) => value.toMap()),
      'jsonParsing': ?jsonParsing,
      'logLevel': ?logLevel,
      'requestBodyInspectionSize': ?requestBodyInspectionSize,
      'userIpRequestHeaders': ?userIpRequestHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonCustomConfig: pulumi.decodeOptionalObjectInput(
        map['jsonCustomConfig'],
        OrganizationSecurityPolicyAdvancedOptionsConfigJsonCustomConfig.fromMap,
      ),
      jsonParsing: pulumi.decodeOptionalInput(
        map['jsonParsing'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      requestBodyInspectionSize: pulumi.decodeOptionalInput(
        map['requestBodyInspectionSize'],
        pulumi.decodeString,
      ),
      userIpRequestHeaders: pulumi.decodeOptionalInput(
        map['userIpRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
