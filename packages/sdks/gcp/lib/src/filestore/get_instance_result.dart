// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_directory_service.dart';
import 'get_instance_effective_replication.dart';
import 'get_instance_file_share.dart';
import 'get_instance_initial_replication.dart';
import 'get_instance_network.dart';
import 'get_instance_performance_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtectionEnabled,
  final String? deletionProtectionReason,
  final String? description,
  final String? desiredReplicaState,
  final List<GetInstanceDirectoryService>? directoryServices,
  final Map<String, String>? effectiveLabels,
  final List<GetInstanceEffectiveReplication>? effectiveReplications,
  final String? etag,
  final List<GetInstanceFileShare>? fileShares,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetInstanceInitialReplication>? initialReplications,
  final String? kmsKeyName,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final List<GetInstanceNetwork>? networks,
  final List<GetInstancePerformanceConfig>? performanceConfigs,
  final String? project,
  final String? protocol,
  final Map<String, String>? pulumiLabels,
  final Map<String, String>? tags,
  final String? tier,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'deletionProtectionReason': ?deletionProtectionReason,
      'description': ?description,
      'desiredReplicaState': ?desiredReplicaState,
      'directoryServices': ?switch (directoryServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceDirectoryService,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'effectiveReplications': ?switch (effectiveReplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceEffectiveReplication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'fileShares': ?switch (fileShares) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceFileShare, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'initialReplications': ?switch (initialReplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceInitialReplication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceNetwork, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'performanceConfigs': ?switch (performanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePerformanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'protocol': ?protocol,
      'pulumiLabels': ?pulumiLabels,
      'tags': ?tags,
      'tier': ?tier,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptional(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      deletionProtectionReason: pulumi.decodeOptional(
        map['deletionProtectionReason'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      desiredReplicaState: pulumi.decodeOptional(
        map['desiredReplicaState'],
        pulumi.decodeString,
      ),
      directoryServices: pulumi.decodeOptional(
        map['directoryServices'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceDirectoryService.fromMap),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveReplications: pulumi.decodeOptional(
        map['effectiveReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceEffectiveReplication.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fileShares: pulumi.decodeOptional(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(value, GetInstanceFileShare.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initialReplications: pulumi.decodeOptional(
        map['initialReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceInitialReplication.fromMap,
        ),
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, GetInstanceNetwork.fromMap),
      ),
      performanceConfigs: pulumi.decodeOptional(
        map['performanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePerformanceConfig.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
