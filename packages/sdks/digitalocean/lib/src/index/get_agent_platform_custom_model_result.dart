// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_custom_model_active_deployment.dart';
import 'get_agent_platform_custom_model_source_ref.dart';

/// Result data returned by getAgentPlatformCustomModel.
class const GetAgentPlatformCustomModelResult({
  final List<GetAgentPlatformCustomModelActiveDeployment>? activeDeployments,
  final String? architecture,
  final int? contextLength,
  final int? costEstimatePerMonth,
  final String? createdAt,
  final String? description,
  final String? errorMessage,
  final int? fileCount,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? inputModalities,
  final String? license,
  final String? name,
  final List<String>? outputModalities,
  final String? parameters,
  final List<GetAgentPlatformCustomModelSourceRef>? sourceReves,
  final String? sourceType,
  final String? status,
  final String? storageRegion,
  final List<String>? tags,
  final String? teamId,
  final String? totalSizeBytes,
  final String? updatedAt,
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDeployments': ?switch (activeDeployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformCustomModelActiveDeployment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'architecture': ?architecture,
      'contextLength': ?contextLength,
      'costEstimatePerMonth': ?costEstimatePerMonth,
      'createdAt': ?createdAt,
      'description': ?description,
      'errorMessage': ?errorMessage,
      'fileCount': ?fileCount,
      'id': ?id,
      'inputModalities': ?inputModalities,
      'license': ?license,
      'name': ?name,
      'outputModalities': ?outputModalities,
      'parameters': ?parameters,
      'sourceReves': ?switch (sourceReves) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformCustomModelSourceRef,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceType': ?sourceType,
      'status': ?status,
      'storageRegion': ?storageRegion,
      'tags': ?tags,
      'teamId': ?teamId,
      'totalSizeBytes': ?totalSizeBytes,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDeployments: pulumi.decodeOptional(
        map['activeDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelActiveDeployment.fromMap,
        ),
      ),
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      contextLength: pulumi.decodeOptional(
        map['contextLength'],
        pulumi.decodeInt,
      ),
      costEstimatePerMonth: pulumi.decodeOptional(
        map['costEstimatePerMonth'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      fileCount: pulumi.decodeOptional(map['fileCount'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inputModalities: pulumi.decodeOptional(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      license: pulumi.decodeOptional(map['license'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputModalities: pulumi.decodeOptional(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(map['parameters'], pulumi.decodeString),
      sourceReves: pulumi.decodeOptional(
        map['sourceReves'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelSourceRef.fromMap,
        ),
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageRegion: pulumi.decodeOptional(
        map['storageRegion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeOptional(map['teamId'], pulumi.decodeString),
      totalSizeBytes: pulumi.decodeOptional(
        map['totalSizeBytes'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
