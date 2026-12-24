// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_configmanagement_config_sync_deployment_override_container.dart';

class const FeatureMembershipConfigmanagementConfigSyncDeploymentOverride({
  /// The override configurations for the containers in the Deployment. Structure is documented below.
  final pulumi.Input<
    List<
      FeatureMembershipConfigmanagementConfigSyncDeploymentOverrideContainer
    >?
  >?
  containers,

  /// The name of the Deployment.
  final pulumi.Input<String?>? deploymentName,

  /// The namespace of the Deployment.
  final pulumi.Input<String?>? deploymentNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeatureMembershipConfigmanagementConfigSyncDeploymentOverrideContainer
            >,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureMembershipConfigmanagementConfigSyncDeploymentOverrideContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentName': ?deploymentName,
      'deploymentNamespace': ?deploymentNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          FeatureMembershipConfigmanagementConfigSyncDeploymentOverrideContainer
              .fromMap,
        ),
      ),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      deploymentNamespace: pulumi.decodeOptionalInput(
        map['deploymentNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
