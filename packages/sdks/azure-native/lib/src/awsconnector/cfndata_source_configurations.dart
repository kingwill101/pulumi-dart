// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnkubernetes_configuration.dart';
import 'cfnmalware_protection_configuration.dart';
import 'cfns3_logs_configuration.dart';

/// Definition of CFNDataSourceConfigurations
class const CFNDataSourceConfigurations({
  /// Property kubernetes
  final pulumi.Input<CFNKubernetesConfiguration?>? kubernetes,

  /// Property malwareProtection
  final pulumi.Input<CFNMalwareProtectionConfiguration?>? malwareProtection,

  /// Property s3Logs
  final pulumi.Input<CFNS3LogsConfiguration?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            CFNKubernetesConfiguration,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
      'malwareProtection':
          ?pulumi.Input.mapOptionalInputValue<
            CFNMalwareProtectionConfiguration,
            Map<String, dynamic>
          >(malwareProtection, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            CFNS3LogsConfiguration,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        CFNKubernetesConfiguration.fromMap,
      ),
      malwareProtection: pulumi.decodeOptionalObjectInput(
        map['malwareProtection'],
        CFNMalwareProtectionConfiguration.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        CFNS3LogsConfiguration.fromMap,
      ),
    );
  }
}
