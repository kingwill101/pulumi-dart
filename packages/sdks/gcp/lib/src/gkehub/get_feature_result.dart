// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config.dart';
import 'get_feature_resource_state.dart';
import 'get_feature_spec.dart';
import 'get_feature_state.dart';

/// Result data returned by getFeature.
class const GetFeatureResult({
  final String? createTime,
  final String? deleteTime,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final List<GetFeatureFleetDefaultMemberConfig>? fleetDefaultMemberConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetFeatureResourceState>? resourceStates,
  final List<GetFeatureSpec>? specs,
  final List<GetFeatureState>? states,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'fleetDefaultMemberConfigs': ?switch (fleetDefaultMemberConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFeatureFleetDefaultMemberConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceStates': ?switch (resourceStates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFeatureResourceState,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'specs': ?switch (specs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFeatureSpec, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'states': ?switch (states) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFeatureState, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fleetDefaultMemberConfigs: pulumi.decodeOptional(
        map['fleetDefaultMemberConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceStates: pulumi.decodeOptional(
        map['resourceStates'],
        (value) =>
            pulumi.decodeObjectList(value, GetFeatureResourceState.fromMap),
      ),
      specs: pulumi.decodeOptional(
        map['specs'],
        (value) => pulumi.decodeObjectList(value, GetFeatureSpec.fromMap),
      ),
      states: pulumi.decodeOptional(
        map['states'],
        (value) => pulumi.decodeObjectList(value, GetFeatureState.fromMap),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
