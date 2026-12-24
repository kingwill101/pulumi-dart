// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogGroupNameConfiguration({
  /// Pattern used for generating destination log group names during centralization. The pattern can contain static text and dynamic variables that are replaced with source attributes. For supported dynamic variables, see the [AWS documentation](https://docs.aws.amazon.com/cloudwatch/latest/observabilityadmin/API_LogGroupNameConfiguration.html). Note that `$` used in dynamic variables must be escaped as `$$` in Terraform configuration.
  required final pulumi.Input<String> logGroupNamePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroupNamePattern': logGroupNamePattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupNamePattern: pulumi.decodeInput(
        map['logGroupNamePattern'],
        pulumi.decodeString,
      ),
    );
  }
}
