// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_to_match_response.dart';
import 'logging_filter_model_properties_response.dart';

/// Definition of awsWafv2LoggingConfiguration
class const AwsWafv2LoggingConfigurationPropertiesResponse({
  /// The Amazon Resource Names (ARNs) of the logging destinations that you want to associate with the web ACL.
  final pulumi.Input<List<String>?>? logDestinationConfigs,

  /// Filtering that specifies which web requests are kept in the logs and which are dropped. You can filter on the rule action and on the web request labels that were applied by matching rules during web ACL evaluation.
  final pulumi.Input<LoggingFilterModelPropertiesResponse?>? loggingFilter,

  /// Indicates whether the logging configuration was created by AWS Firewall Manager, as part of an AWS WAF policy configuration. If true, only Firewall Manager can modify or delete the configuration.
  final pulumi.Input<bool?>? managedByFirewallManager,

  /// The parts of the request that you want to keep out of the logs. For example, if you redact the HEADER field, the HEADER field in the firehose will be xxx.
  final pulumi.Input<List<FieldToMatchResponse>?>? redactedFields,

  /// The Amazon Resource Name (ARN) of the web ACL that you want to associate with LogDestinationConfigs.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestinationConfigs': ?logDestinationConfigs,
      'loggingFilter':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingFilterModelPropertiesResponse,
            Map<String, dynamic>
          >(loggingFilter, (value) => value.toMap()),
      'managedByFirewallManager': ?managedByFirewallManager,
      'redactedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldToMatchResponse>,
            List<Map<String, dynamic>>
          >(
            redactedFields,
            (value) =>
                pulumi.Input.encodeList<
                  FieldToMatchResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestinationConfigs: pulumi.decodeOptionalInput(
        map['logDestinationConfigs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingFilter: pulumi.decodeOptionalObjectInput(
        map['loggingFilter'],
        LoggingFilterModelPropertiesResponse.fromMap,
      ),
      managedByFirewallManager: pulumi.decodeOptionalInput(
        map['managedByFirewallManager'],
        pulumi.decodeBool,
      ),
      redactedFields: pulumi.decodeOptionalInput(
        map['redactedFields'],
        (value) => pulumi.decodeObjectList(value, FieldToMatchResponse.fromMap),
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
