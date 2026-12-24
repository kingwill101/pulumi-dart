// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config.dart';
import 'feature_resource_state.dart';
import 'feature_spec.dart';
import 'feature_state.dart';

/// Input properties used for looking up and filtering Feature resources.
class const FeatureGkehubState({
  /// Output only. When the Feature resource was created.
  final pulumi.Input<String?>? createTime,

  /// Output only. When the Feature resource was deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. Fleet Default Membership Configuration.
  /// Structure is documented below.
  final pulumi.Input<FeatureFleetDefaultMemberConfig?>?
  fleetDefaultMemberConfig,

  /// GCP labels for this Feature.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// The full, unique name of this Feature resource
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// State of the Feature resource itself.
  /// Structure is documented below.
  final pulumi.Input<List<FeatureResourceState>?>? resourceStates,

  /// Optional. Hub-wide Feature configuration. If this Feature does not support any Hub-wide configuration, this field may be unused.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpec?>? spec,

  /// (Output)
  /// Output only. The "running state" of the Feature in this Hub.
  /// Structure is documented below.
  final pulumi.Input<List<FeatureState>?>? states,

  /// (Output)
  /// The time this status and any related Feature-specific details were updated. A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z"
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'fleetDefaultMemberConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfig,
            Map<String, dynamic>
          >(fleetDefaultMemberConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<FeatureResourceState>,
            List<Map<String, dynamic>>
          >(
            resourceStates,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureResourceState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<FeatureState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<FeatureState, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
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
      fleetDefaultMemberConfig: pulumi.decodeOptionalObjectInput(
        map['fleetDefaultMemberConfig'],
        FeatureFleetDefaultMemberConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceStates: pulumi.decodeOptionalInput(
        map['resourceStates'],
        (value) => pulumi.decodeObjectList(value, FeatureResourceState.fromMap),
      ),
      spec: pulumi.decodeOptionalObjectInput(map['spec'], FeatureSpec.fromMap),
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(value, FeatureState.fromMap),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
