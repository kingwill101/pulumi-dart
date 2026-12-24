// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_traffic_current.dart';
import 'app_hosting_traffic_rollout_policy.dart';
import 'app_hosting_traffic_target.dart';

/// Input properties used for looking up and filtering AppHostingTraffic resources.
class const AppHostingTrafficState({
  /// Id of the backend that this Traffic config applies to
  final pulumi.Input<String?>? backend,

  /// Time at which the backend was created.
  final pulumi.Input<String?>? createTime,

  /// Current state of traffic allocation for the backend.
  /// When setting `target`, this field may differ for some time until the desired state is reached.
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingTrafficCurrent>?>? currents,

  /// Time at which the backend was deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Server-computed checksum based on other values; may be sent
  /// on update or delete to ensure operation is done on expected resource.
  final pulumi.Input<String?>? etag,

  /// The location the Backend that this Traffic config applies to
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the backend traffic config
  /// Format:
  /// `projects/{project}/locations/{locationId}/backends/{backendId}/traffic`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The policy for how builds and rollouts are triggered and rolled out.
  /// Structure is documented below.
  final pulumi.Input<AppHostingTrafficRolloutPolicy?>? rolloutPolicy,

  /// Set to manually control the desired traffic for the backend. This will
  /// cause current to eventually match this value. The percentages must add
  /// up to 100.
  /// Structure is documented below.
  final pulumi.Input<AppHostingTrafficTarget?>? target,

  /// System-assigned, unique identifier.
  final pulumi.Input<String?>? uid,

  /// Time at which the backend was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backend': ?backend,
      'createTime': ?createTime,
      'currents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingTrafficCurrent>,
            List<Map<String, dynamic>>
          >(
            currents,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingTrafficCurrent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deleteTime': ?deleteTime,
      'etag': ?etag,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingTrafficRolloutPolicy,
            Map<String, dynamic>
          >(rolloutPolicy, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingTrafficTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backend: pulumi.decodeOptionalInput(map['backend'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      currents: pulumi.decodeOptionalInput(
        map['currents'],
        (value) =>
            pulumi.decodeObjectList(value, AppHostingTrafficCurrent.fromMap),
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['rolloutPolicy'],
        AppHostingTrafficRolloutPolicy.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        AppHostingTrafficTarget.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
