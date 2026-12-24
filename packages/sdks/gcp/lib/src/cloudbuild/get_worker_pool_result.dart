// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_network_config.dart';
import 'get_worker_pool_private_service_connect.dart';
import 'get_worker_pool_worker_config.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolResult({
  final Map<String, String>? annotations,
  final String? createTime,
  final String? deleteTime,
  final String? deletionPolicy,
  final String? displayName,
  final Map<String, String>? effectiveAnnotations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final List<GetWorkerPoolNetworkConfig>? networkConfigs,
  final List<GetWorkerPoolPrivateServiceConnect>? privateServiceConnects,
  final String? project,
  final String? state,
  final String? uid,
  final String? updateTime,
  final List<GetWorkerPoolWorkerConfig>? workerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveAnnotations': ?effectiveAnnotations,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkConfigs': ?switch (networkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateServiceConnects': ?switch (privateServiceConnects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolPrivateServiceConnect,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'workerConfigs': ?switch (workerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerPoolWorkerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfigs: pulumi.decodeOptional(
        map['networkConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolNetworkConfig.fromMap),
      ),
      privateServiceConnects: pulumi.decodeOptional(
        map['privateServiceConnects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolPrivateServiceConnect.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workerConfigs: pulumi.decodeOptional(
        map['workerConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolWorkerConfig.fromMap),
      ),
    );
  }
}
