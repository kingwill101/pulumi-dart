// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration {
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String> region;

  /// Creates a new [CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration].
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  const CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration({
    required this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
    };
  }

  factory CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration.fromMap(Map<String, dynamic> map) {
    return CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration(
      region: pulumi.Input.fromValue(map['region'] as String),
    );
  }
}
