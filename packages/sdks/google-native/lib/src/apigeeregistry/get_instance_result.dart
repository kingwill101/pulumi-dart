// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_response.dart';
import 'config_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// Build info of the Instance if it's in `ACTIVE` state.
  final BuildResponse? build,

  /// Config of the Instance.
  final ConfigResponse? config,

  /// Creation timestamp.
  final String? createTime,

  /// Format: `projects/*/locations/*/instance`. Currently only `locations/global` is supported.
  final String? name,

  /// The current state of the Instance.
  final String? state,

  /// Extra information of Instance.State if the state is `FAILED`.
  final String? stateMessage,

  /// Last update timestamp.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'build': ?build?.toMap(),
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'name': ?name,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeNullableObject(map['build'], BuildResponse.fromMap),
      config: pulumi.decodeNullableObject(
        map['config'],
        ConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
