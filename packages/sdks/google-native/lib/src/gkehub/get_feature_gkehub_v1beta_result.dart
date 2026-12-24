// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_feature_spec_response_gkehub_v1beta.dart';
import 'common_feature_state_response_gkehub_v1beta.dart';
import 'common_fleet_default_member_config_spec_response_gkehub_v1beta.dart';
import 'feature_resource_state_response_gkehub_v1beta.dart';

/// Result data returned by getFeature.
class const GetFeatureGkehubV1betaResult({
  /// When the Feature resource was created.
  final String? createTime,

  /// When the Feature resource was deleted.
  final String? deleteTime,

  /// Optional. Feature configuration applicable to all memberships of the fleet.
  final CommonFleetDefaultMemberConfigSpecResponseGkehubV1beta?
  fleetDefaultMemberConfig,

  /// Labels for this Feature.
  final Map<String, String>? labels,

  /// Optional. Membership-specific configuration for this Feature. If this Feature does not support any per-Membership configuration, this field may be unused. The keys indicate which Membership the configuration is for, in the form: `projects/{p}/locations/{l}/memberships/{m}` Where {p} is the project, {l} is a valid location and {m} is a valid Membership in this project at that location. {p} WILL match the Feature's project. {p} will always be returned as the project number, but the project ID is also accepted during input. If the same Membership is specified in the map twice (using the project ID form, and the project number form), exactly ONE of the entries will be saved, with no guarantees as to which. For this reason, it is recommended the same format be used for all entries when mutating a Feature.
  final Map<String, String>? membershipSpecs,

  /// Membership-specific Feature status. If this Feature does report any per-Membership status, this field may be unused. The keys indicate which Membership the state is for, in the form: `projects/{p}/locations/{l}/memberships/{m}` Where {p} is the project number, {l} is a valid location and {m} is a valid Membership in this project at that location. {p} MUST match the Feature's project number.
  final Map<String, String>? membershipStates,

  /// The full, unique name of this Feature resource in the format `projects/*/locations/*/features/*`.
  final String? name,

  /// State of the Feature resource itself.
  final FeatureResourceStateResponseGkehubV1beta? resourceState,

  /// Optional. Scope-specific configuration for this Feature. If this Feature does not support any per-Scope configuration, this field may be unused. The keys indicate which Scope the configuration is for, in the form: `projects/{p}/locations/global/scopes/{s}` Where {p} is the project, {s} is a valid Scope in this project. {p} WILL match the Feature's project. {p} will always be returned as the project number, but the project ID is also accepted during input. If the same Scope is specified in the map twice (using the project ID form, and the project number form), exactly ONE of the entries will be saved, with no guarantees as to which. For this reason, it is recommended the same format be used for all entries when mutating a Feature.
  final Map<String, String>? scopeSpecs,

  /// Scope-specific Feature status. If this Feature does report any per-Scope status, this field may be unused. The keys indicate which Scope the state is for, in the form: `projects/{p}/locations/global/scopes/{s}` Where {p} is the project, {s} is a valid Scope in this project. {p} WILL match the Feature's project.
  final Map<String, String>? scopeStates,

  /// Optional. Hub-wide Feature configuration. If this Feature does not support any Hub-wide configuration, this field may be unused.
  final CommonFeatureSpecResponseGkehubV1beta? spec,

  /// The Hub-wide Feature state.
  final CommonFeatureStateResponseGkehubV1beta? state,

  /// When the Feature resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'fleetDefaultMemberConfig': ?fleetDefaultMemberConfig?.toMap(),
      'labels': ?labels,
      'membershipSpecs': ?membershipSpecs,
      'membershipStates': ?membershipStates,
      'name': ?name,
      'resourceState': ?resourceState?.toMap(),
      'scopeSpecs': ?scopeSpecs,
      'scopeStates': ?scopeStates,
      'spec': ?spec?.toMap(),
      'state': ?state?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      fleetDefaultMemberConfig: pulumi.decodeNullableObject(
        map['fleetDefaultMemberConfig'],
        CommonFleetDefaultMemberConfigSpecResponseGkehubV1beta.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      membershipSpecs: pulumi.decodeOptional(
        map['membershipSpecs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      membershipStates: pulumi.decodeOptional(
        map['membershipStates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceState: pulumi.decodeNullableObject(
        map['resourceState'],
        FeatureResourceStateResponseGkehubV1beta.fromMap,
      ),
      scopeSpecs: pulumi.decodeOptional(
        map['scopeSpecs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scopeStates: pulumi.decodeOptional(
        map['scopeStates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      spec: pulumi.decodeNullableObject(
        map['spec'],
        CommonFeatureSpecResponseGkehubV1beta.fromMap,
      ),
      state: pulumi.decodeNullableObject(
        map['state'],
        CommonFeatureStateResponseGkehubV1beta.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
