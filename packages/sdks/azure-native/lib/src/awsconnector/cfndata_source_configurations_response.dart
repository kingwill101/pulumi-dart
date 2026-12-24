// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnkubernetes_configuration_response.dart';
import 'cfnmalware_protection_configuration_response.dart';
import 'cfns3_logs_configuration_response.dart';

/// Definition of CFNDataSourceConfigurations
class const CFNDataSourceConfigurationsResponse({
  /// Property kubernetes
  final pulumi.Input<CFNKubernetesConfigurationResponse?>? kubernetes,

  /// Property malwareProtection
  final pulumi.Input<CFNMalwareProtectionConfigurationResponse?>?
  malwareProtection,

  /// Property s3Logs
  final pulumi.Input<CFNS3LogsConfigurationResponse?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            CFNKubernetesConfigurationResponse,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
      'malwareProtection':
          ?pulumi.Input.mapOptionalInputValue<
            CFNMalwareProtectionConfigurationResponse,
            Map<String, dynamic>
          >(malwareProtection, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            CFNS3LogsConfigurationResponse,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        CFNKubernetesConfigurationResponse.fromMap,
      ),
      malwareProtection: pulumi.decodeOptionalObjectInput(
        map['malwareProtection'],
        CFNMalwareProtectionConfigurationResponse.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        CFNS3LogsConfigurationResponse.fromMap,
      ),
    );
  }
}
