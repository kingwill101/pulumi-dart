// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_host_config.dart';
import 'instance_private_config.dart';
import 'instance_workforce_identity_federation_config.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Time the Instance was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to PREVENT.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// A list of hostnames for this instance.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceHostConfig>?>? hostConfigs,

  /// The name for the Instance.
  final pulumi.Input<String?>? instanceId,

  /// Customer-managed encryption key name, in the format projects/*/locations/*/keyRings/*/cryptoKeys/*.
  final pulumi.Input<String?>? kmsKey,

  /// Labels as key value pairs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the Instance.
  final pulumi.Input<String?>? location,

  /// The resource name for the Instance.
  final pulumi.Input<String?>? name,

  /// Private settings for private instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePrivateConfig?>? privateConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The current state of the Instance.
  final pulumi.Input<String?>? state,

  /// Provides information about the current instance state.
  final pulumi.Input<String?>? stateNote,

  /// Time the Instance was updated in UTC.
  final pulumi.Input<String?>? updateTime,

  /// Configuration for Workforce Identity Federation to support third party identity provider.
  /// If unset, defaults to the Google OIDC IdP.
  /// Structure is documented below.
  final pulumi.Input<InstanceWorkforceIdentityFederationConfig?>?
  workforceIdentityFederationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'hostConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceHostConfig>,
            List<Map<String, dynamic>>
          >(
            hostConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceHostConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceId': ?instanceId,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'privateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePrivateConfig,
            Map<String, dynamic>
          >(privateConfig, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
      'stateNote': ?stateNote,
      'updateTime': ?updateTime,
      'workforceIdentityFederationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceWorkforceIdentityFederationConfig,
            Map<String, dynamic>
          >(workforceIdentityFederationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hostConfigs: pulumi.decodeOptionalInput(
        map['hostConfigs'],
        (value) => pulumi.decodeObjectList(value, InstanceHostConfig.fromMap),
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateConfig: pulumi.decodeOptionalObjectInput(
        map['privateConfig'],
        InstancePrivateConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateNote: pulumi.decodeOptionalInput(
        map['stateNote'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      workforceIdentityFederationConfig: pulumi.decodeOptionalObjectInput(
        map['workforceIdentityFederationConfig'],
        InstanceWorkforceIdentityFederationConfig.fromMap,
      ),
    );
  }
}
