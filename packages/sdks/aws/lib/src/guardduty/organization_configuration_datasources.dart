// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_datasources_kubernetes.dart';
import 'organization_configuration_datasources_malware_protection.dart';
import 'organization_configuration_datasources_s3_logs.dart';

class const OrganizationConfigurationDatasources({
  /// Enable Kubernetes Audit Logs Monitoring automatically for new member accounts.
  final pulumi.Input<OrganizationConfigurationDatasourcesKubernetes?>?
  kubernetes,

  /// Enable Malware Protection automatically for new member accounts.
  final pulumi.Input<OrganizationConfigurationDatasourcesMalwareProtection?>?
  malwareProtection,

  /// Enable S3 Protection automatically for new member accounts.
  final pulumi.Input<OrganizationConfigurationDatasourcesS3Logs?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationDatasourcesKubernetes,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
      'malwareProtection':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationDatasourcesMalwareProtection,
            Map<String, dynamic>
          >(malwareProtection, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationDatasourcesS3Logs,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        OrganizationConfigurationDatasourcesKubernetes.fromMap,
      ),
      malwareProtection: pulumi.decodeOptionalObjectInput(
        map['malwareProtection'],
        OrganizationConfigurationDatasourcesMalwareProtection.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        OrganizationConfigurationDatasourcesS3Logs.fromMap,
      ),
    );
  }
}
