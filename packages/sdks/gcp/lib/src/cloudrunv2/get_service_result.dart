// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_binary_authorization.dart';
import 'get_service_build_config.dart';
import 'get_service_condition.dart';
import 'get_service_multi_region_setting.dart';
import 'get_service_scaling.dart';
import 'get_service_template.dart';
import 'get_service_terminal_condition.dart';
import 'get_service_traffic.dart';
import 'get_service_traffic_status.dart';

/// Result data returned by getService.
class const GetServiceResult({
  final Map<String, String>? annotations,
  final List<GetServiceBinaryAuthorization>? binaryAuthorizations,
  final List<GetServiceBuildConfig>? buildConfigs,
  final String? client,
  final String? clientVersion,
  final List<GetServiceCondition>? conditions,
  final String? createTime,
  final String? creator,
  final List<String>? customAudiences,
  final bool? defaultUriDisabled,
  final String? deleteTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? description,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? etag,
  final String? expireTime,
  final String? functionalType,
  final String? generation,
  final bool? iapEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ingress,
  final bool? invokerIamDisabled,
  final Map<String, String>? labels,
  final String? lastModifier,
  final String? latestCreatedRevision,
  final String? latestReadyRevision,
  final String? launchStage,
  final String? location,
  final List<GetServiceMultiRegionSetting>? multiRegionSettings,
  final String? name,
  final String? observedGeneration,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final bool? reconciling,
  final List<GetServiceScaling>? scalings,
  final bool? sshEnabled,
  final Map<String, String>? tags,
  final List<GetServiceTemplate>? templates,
  final List<GetServiceTerminalCondition>? terminalConditions,
  final List<GetServiceTrafficStatus>? trafficStatuses,
  final List<GetServiceTraffic>? traffics,
  final String? uid,
  final String? updateTime,
  final String? uri,
  final List<String>? urls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorizations': ?switch (binaryAuthorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceBinaryAuthorization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'buildConfigs': ?switch (buildConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceBuildConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceCondition, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'creator': ?creator,
      'customAudiences': ?customAudiences,
      'defaultUriDisabled': ?defaultUriDisabled,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'functionalType': ?functionalType,
      'generation': ?generation,
      'iapEnabled': ?iapEnabled,
      'id': ?id,
      'ingress': ?ingress,
      'invokerIamDisabled': ?invokerIamDisabled,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedRevision': ?latestCreatedRevision,
      'latestReadyRevision': ?latestReadyRevision,
      'launchStage': ?launchStage,
      'location': ?location,
      'multiRegionSettings': ?switch (multiRegionSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceMultiRegionSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'scalings': ?switch (scalings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceScaling, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sshEnabled': ?sshEnabled,
      'tags': ?tags,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'terminalConditions': ?switch (terminalConditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceTerminalCondition,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'trafficStatuses': ?switch (trafficStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceTrafficStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'traffics': ?switch (traffics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTraffic, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
      'uri': ?uri,
      'urls': ?urls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorizations: pulumi.decodeOptional(
        map['binaryAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceBinaryAuthorization.fromMap,
        ),
      ),
      buildConfigs: pulumi.decodeOptional(
        map['buildConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceBuildConfig.fromMap),
      ),
      client: pulumi.decodeOptional(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, GetServiceCondition.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      customAudiences: pulumi.decodeOptional(
        map['customAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultUriDisabled: pulumi.decodeOptional(
        map['defaultUriDisabled'],
        pulumi.decodeBool,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      functionalType: pulumi.decodeOptional(
        map['functionalType'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      iapEnabled: pulumi.decodeOptional(map['iapEnabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingress: pulumi.decodeOptional(map['ingress'], pulumi.decodeString),
      invokerIamDisabled: pulumi.decodeOptional(
        map['invokerIamDisabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptional(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedRevision: pulumi.decodeOptional(
        map['latestCreatedRevision'],
        pulumi.decodeString,
      ),
      latestReadyRevision: pulumi.decodeOptional(
        map['latestReadyRevision'],
        pulumi.decodeString,
      ),
      launchStage: pulumi.decodeOptional(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      multiRegionSettings: pulumi.decodeOptional(
        map['multiRegionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceMultiRegionSetting.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptional(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      scalings: pulumi.decodeOptional(
        map['scalings'],
        (value) => pulumi.decodeObjectList(value, GetServiceScaling.fromMap),
      ),
      sshEnabled: pulumi.decodeOptional(map['sshEnabled'], pulumi.decodeBool),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(value, GetServiceTemplate.fromMap),
      ),
      terminalConditions: pulumi.decodeOptional(
        map['terminalConditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTerminalCondition.fromMap),
      ),
      trafficStatuses: pulumi.decodeOptional(
        map['trafficStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTrafficStatus.fromMap),
      ),
      traffics: pulumi.decodeOptional(
        map['traffics'],
        (value) => pulumi.decodeObjectList(value, GetServiceTraffic.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      urls: pulumi.decodeOptional(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
