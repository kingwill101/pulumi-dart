// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_intelligence_external_reference.dart';
import 'threat_intelligence_granular_marking_model.dart';
import 'threat_intelligence_kill_chain_phase.dart';
import 'threat_intelligence_parsed_pattern.dart';

/// {@template pulumi_securityinsights_threat_intelligence_indicator_args_doc}
/// The set of arguments for ThreatIntelligenceIndicator.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_threat_intelligence_indicator_args_doc}
class const ThreatIntelligenceIndicatorArgs({
  /// Confidence of threat intelligence entity
  final pulumi.Input<int?>? confidence,

  /// Created by
  final pulumi.Input<String?>? created,

  /// Created by reference of threat intelligence entity
  final pulumi.Input<String?>? createdByRef,

  /// Is threat intelligence entity defanged
  final pulumi.Input<bool?>? defanged,

  /// Description of a threat intelligence entity
  final pulumi.Input<String?>? description,

  /// Display name of a threat intelligence entity
  final pulumi.Input<String?>? displayName,

  /// Extensions map
  final pulumi.Input<dynamic>? extensions,

  /// External ID of threat intelligence entity
  final pulumi.Input<String?>? externalId,

  /// External last updated time in UTC
  final pulumi.Input<String?>? externalLastUpdatedTimeUtc,

  /// External References
  final pulumi.Input<List<ThreatIntelligenceExternalReference>?>?
  externalReferences,

  /// Granular Markings
  final pulumi.Input<List<ThreatIntelligenceGranularMarkingModel>?>?
  granularMarkings,

  /// Indicator types of threat intelligence entities
  final pulumi.Input<List<String>?>? indicatorTypes,

  /// Kill chain phases
  final pulumi.Input<List<ThreatIntelligenceKillChainPhase>?>? killChainPhases,

  /// The kind of the threat intelligence entity
  /// Expected value is 'indicator'.
  required final pulumi.Input<String> kind,

  /// Labels  of threat intelligence entity
  final pulumi.Input<List<String>?>? labels,

  /// Language of threat intelligence entity
  final pulumi.Input<String?>? language,

  /// Last updated time in UTC
  final pulumi.Input<String?>? lastUpdatedTimeUtc,

  /// Modified by
  final pulumi.Input<String?>? modified,

  /// Threat intelligence indicator name field.
  final pulumi.Input<String?>? name,

  /// Threat intelligence entity object marking references
  final pulumi.Input<List<String>?>? objectMarkingRefs,

  /// Parsed patterns
  final pulumi.Input<List<ThreatIntelligenceParsedPattern>?>? parsedPattern,

  /// Pattern of a threat intelligence entity
  final pulumi.Input<String?>? pattern,

  /// Pattern type of a threat intelligence entity
  final pulumi.Input<String?>? patternType,

  /// Pattern version of a threat intelligence entity
  final pulumi.Input<String?>? patternVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Is threat intelligence entity revoked
  final pulumi.Input<bool?>? revoked,

  /// Source of a threat intelligence entity
  final pulumi.Input<String?>? source,

  /// List of tags
  final pulumi.Input<List<String>?>? threatIntelligenceTags,

  /// Threat types
  final pulumi.Input<List<String>?>? threatTypes,

  /// Valid from
  final pulumi.Input<String?>? validFrom,

  /// Valid until
  final pulumi.Input<String?>? validUntil,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': ?confidence,
      'created': ?created,
      'createdByRef': ?createdByRef,
      'defanged': ?defanged,
      'description': ?description,
      'displayName': ?displayName,
      'extensions': ?extensions,
      'externalId': ?externalId,
      'externalLastUpdatedTimeUtc': ?externalLastUpdatedTimeUtc,
      'externalReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceExternalReference>,
            List<Map<String, dynamic>>
          >(
            externalReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceExternalReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'granularMarkings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceGranularMarkingModel>,
            List<Map<String, dynamic>>
          >(
            granularMarkings,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceGranularMarkingModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'indicatorTypes': ?indicatorTypes,
      'killChainPhases':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceKillChainPhase>,
            List<Map<String, dynamic>>
          >(
            killChainPhases,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceKillChainPhase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'labels': ?labels,
      'language': ?language,
      'lastUpdatedTimeUtc': ?lastUpdatedTimeUtc,
      'modified': ?modified,
      'name': ?name,
      'objectMarkingRefs': ?objectMarkingRefs,
      'parsedPattern':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceParsedPattern>,
            List<Map<String, dynamic>>
          >(
            parsedPattern,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceParsedPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pattern': ?pattern,
      'patternType': ?patternType,
      'patternVersion': ?patternVersion,
      'resourceGroupName': resourceGroupName,
      'revoked': ?revoked,
      'source': ?source,
      'threatIntelligenceTags': ?threatIntelligenceTags,
      'threatTypes': ?threatTypes,
      'validFrom': ?validFrom,
      'validUntil': ?validUntil,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeOptionalInput(
        map['confidence'],
        pulumi.decodeInt,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      createdByRef: pulumi.decodeOptionalInput(
        map['createdByRef'],
        pulumi.decodeString,
      ),
      defanged: pulumi.decodeOptionalInput(map['defanged'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => value,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      externalLastUpdatedTimeUtc: pulumi.decodeOptionalInput(
        map['externalLastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      externalReferences: pulumi.decodeOptionalInput(
        map['externalReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceExternalReference.fromMap,
        ),
      ),
      granularMarkings: pulumi.decodeOptionalInput(
        map['granularMarkings'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceGranularMarkingModel.fromMap,
        ),
      ),
      indicatorTypes: pulumi.decodeOptionalInput(
        map['indicatorTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      killChainPhases: pulumi.decodeOptionalInput(
        map['killChainPhases'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceKillChainPhase.fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      lastUpdatedTimeUtc: pulumi.decodeOptionalInput(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectMarkingRefs: pulumi.decodeOptionalInput(
        map['objectMarkingRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parsedPattern: pulumi.decodeOptionalInput(
        map['parsedPattern'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceParsedPattern.fromMap,
        ),
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptionalInput(
        map['patternType'],
        pulumi.decodeString,
      ),
      patternVersion: pulumi.decodeOptionalInput(
        map['patternVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revoked: pulumi.decodeOptionalInput(map['revoked'], pulumi.decodeBool),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      threatIntelligenceTags: pulumi.decodeOptionalInput(
        map['threatIntelligenceTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threatTypes: pulumi.decodeOptionalInput(
        map['threatTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validFrom: pulumi.decodeOptionalInput(
        map['validFrom'],
        pulumi.decodeString,
      ),
      validUntil: pulumi.decodeOptionalInput(
        map['validUntil'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
