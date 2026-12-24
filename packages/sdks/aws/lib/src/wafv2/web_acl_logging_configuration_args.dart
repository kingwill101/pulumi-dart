// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_logging_configuration_logging_filter.dart';
import 'web_acl_logging_configuration_redacted_field.dart';

/// {@template pulumi_wafv2_web_acl_logging_configuration_web_acl_logging_configuration_args_doc}
/// The set of arguments for WebAclLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_wafv2_web_acl_logging_configuration_web_acl_logging_configuration_args_doc}
class const WebAclLoggingConfigurationArgs({
  /// Configuration block that allows you to associate Amazon Kinesis Data Firehose, CloudWatch Log log group, or S3 bucket ARNs with the web ACL. **Note:** data firehose, log group, or bucket name **must** be prefixed with `aws-waf-logs-`, e.g. `aws-waf-logs-example-firehose`, `aws-waf-logs-example-log-group`, or `aws-waf-logs-example-bucket`.
  required final pulumi.Input<List<String>> logDestinationConfigs,

  /// Configuration block that specifies which web requests are kept in the logs and which are dropped. It allows filtering based on the rule action and the web request labels applied by matching rules during web ACL evaluation. For more details, refer to the `loggingFilter` Block section below.
  final pulumi.Input<WebAclLoggingConfigurationLoggingFilter?>? loggingFilter,

  /// Configuration for parts of the request that you want to keep out of the logs. Up to 100 `redactedFields` blocks are supported. See `redactedFields` Block below for more details.
  final pulumi.Input<List<WebAclLoggingConfigurationRedactedField>?>?
  redactedFields,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the web ACL that you want to associate with `logDestinationConfigs`.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestinationConfigs': logDestinationConfigs,
      'loggingFilter':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclLoggingConfigurationLoggingFilter,
            Map<String, dynamic>
          >(loggingFilter, (value) => value.toMap()),
      'redactedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclLoggingConfigurationRedactedField>,
            List<Map<String, dynamic>>
          >(
            redactedFields,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclLoggingConfigurationRedactedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestinationConfigs: pulumi.decodeInput(
        map['logDestinationConfigs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingFilter: pulumi.decodeOptionalObjectInput(
        map['loggingFilter'],
        WebAclLoggingConfigurationLoggingFilter.fromMap,
      ),
      redactedFields: pulumi.decodeOptionalInput(
        map['redactedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclLoggingConfigurationRedactedField.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
