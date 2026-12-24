// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_configmanagement_config_sync_git.dart';
import 'feature_fleet_default_member_config_configmanagement_config_sync_oci.dart';

class const FeatureFleetDefaultMemberConfigConfigmanagementConfigSync({
  /// Enables the installation of ConfigSync. If set to true, ConfigSync resources will be created and the other ConfigSync fields will be applied if exist. If set to false, all other ConfigSync fields will be ignored, ConfigSync resources will be deleted. If omitted, ConfigSync resources will be managed depends on the presence of the git or oci field.
  final pulumi.Input<bool?>? enabled,

  /// Git repo configuration for the cluster
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncGit?
  >?
  git,

  /// The Email of the Google Cloud Service Account (GSA) used for exporting Config Sync metrics to Cloud Monitoring. The GSA should have the Monitoring Metric Writer(roles/monitoring.metricWriter) IAM role. The Kubernetes ServiceAccount `default` in the namespace `config-management-monitoring` should be bound to the GSA.
  final pulumi.Input<String?>? metricsGcpServiceAccountEmail,

  /// OCI repo configuration for the cluster
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncOci?
  >?
  oci,

  /// Set to true to enable the Config Sync admission webhook to prevent drifts. If set to `false`, disables the Config Sync admission webhook and does not prevent drifts.
  final pulumi.Input<bool?>? preventDrift,

  /// Specifies whether the Config Sync Repo is in hierarchical or unstructured mode
  final pulumi.Input<String?>? sourceFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'metricsGcpServiceAccountEmail': ?metricsGcpServiceAccountEmail,
      'oci':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncOci,
            Map<String, dynamic>
          >(oci, (value) => value.toMap()),
      'preventDrift': ?preventDrift,
      'sourceFormat': ?sourceFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncGit.fromMap,
      ),
      metricsGcpServiceAccountEmail: pulumi.decodeOptionalInput(
        map['metricsGcpServiceAccountEmail'],
        pulumi.decodeString,
      ),
      oci: pulumi.decodeOptionalObjectInput(
        map['oci'],
        FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncOci.fromMap,
      ),
      preventDrift: pulumi.decodeOptionalInput(
        map['preventDrift'],
        pulumi.decodeBool,
      ),
      sourceFormat: pulumi.decodeOptionalInput(
        map['sourceFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
