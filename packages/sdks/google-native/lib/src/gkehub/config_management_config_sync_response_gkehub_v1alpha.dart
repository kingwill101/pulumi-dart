// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_git_config_response_gkehub_v1alpha.dart';
import 'config_management_oci_config_response_gkehub_v1alpha.dart';

/// Configuration for Config Sync
class const ConfigManagementConfigSyncResponseGkehubV1alpha({
  /// Set to true to allow the vertical scaling. Defaults to false which disallows vertical scaling. This field is deprecated.
  required final pulumi.Input<bool> allowVerticalScale,

  /// Enables the installation of ConfigSync. If set to true, ConfigSync resources will be created and the other ConfigSync fields will be applied if exist. If set to false, all other ConfigSync fields will be ignored, ConfigSync resources will be deleted. If omitted, ConfigSync resources will be managed depends on the presence of the git or oci field.
  required final pulumi.Input<bool> enabled,

  /// Git repo configuration for the cluster.
  required final pulumi.Input<ConfigManagementGitConfigResponseGkehubV1alpha>
  git,

  /// The Email of the Google Cloud Service Account (GSA) used for exporting Config Sync metrics to Cloud Monitoring and Cloud Monarch when Workload Identity is enabled. The GSA should have the Monitoring Metric Writer (roles/monitoring.metricWriter) IAM role. The Kubernetes ServiceAccount `default` in the namespace `config-management-monitoring` should be bound to the GSA. This field is required when automatic Feature management is enabled.
  required final pulumi.Input<String> metricsGcpServiceAccountEmail,

  /// OCI repo configuration for the cluster
  required final pulumi.Input<ConfigManagementOciConfigResponseGkehubV1alpha>
  oci,

  /// Set to true to enable the Config Sync admission webhook to prevent drifts. If set to `false`, disables the Config Sync admission webhook and does not prevent drifts.
  required final pulumi.Input<bool> preventDrift,

  /// Specifies whether the Config Sync Repo is in "hierarchical" or "unstructured" mode.
  required final pulumi.Input<String> sourceFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVerticalScale': allowVerticalScale,
      'enabled': enabled,
      'git':
          pulumi.Input.mapInputValue<
            ConfigManagementGitConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'metricsGcpServiceAccountEmail': metricsGcpServiceAccountEmail,
      'oci':
          pulumi.Input.mapInputValue<
            ConfigManagementOciConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(oci, (value) => value.toMap()),
      'preventDrift': preventDrift,
      'sourceFormat': sourceFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVerticalScale: pulumi.decodeInput(
        map['allowVerticalScale'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      git: pulumi.decodeObjectInput(
        map['git'],
        ConfigManagementGitConfigResponseGkehubV1alpha.fromMap,
      ),
      metricsGcpServiceAccountEmail: pulumi.decodeInput(
        map['metricsGcpServiceAccountEmail'],
        pulumi.decodeString,
      ),
      oci: pulumi.decodeObjectInput(
        map['oci'],
        ConfigManagementOciConfigResponseGkehubV1alpha.fromMap,
      ),
      preventDrift: pulumi.decodeInput(map['preventDrift'], pulumi.decodeBool),
      sourceFormat: pulumi.decodeInput(
        map['sourceFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
