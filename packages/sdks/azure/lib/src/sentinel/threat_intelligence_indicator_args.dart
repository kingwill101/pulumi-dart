// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_intelligence_indicator_external_reference.dart';
import 'threat_intelligence_indicator_granular_marking.dart';
import 'threat_intelligence_indicator_kill_chain_phase.dart';

/// {@template pulumi_sentinel_threat_intelligence_indicator_threat_intelligence_indicator_args_doc}
/// The set of arguments for ThreatIntelligenceIndicator.
/// {@endtemplate}
/// {@macro pulumi_sentinel_threat_intelligence_indicator_threat_intelligence_indicator_args_doc}
class const ThreatIntelligenceIndicatorArgs({
  /// Confidence levels of the Threat Intelligence Indicator.
  final pulumi.Input<int?>? confidence,

  /// The creator of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? createdBy,

  /// The description of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? description,

  /// The display name of the Threat Intelligence Indicator.
  required final pulumi.Input<String> displayName,

  /// The extension config of the Threat Intelligence Indicator in JSON format.
  final pulumi.Input<String?>? extension,

  /// One or more `externalReference` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorExternalReference>?>?
  externalReferences,

  /// One or more `granularMarking` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorGranularMarking>?>?
  granularMarkings,

  /// One or more `killChainPhase` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorKillChainPhase>?>?
  killChainPhases,

  /// The language of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? language,

  /// Specifies a list of Threat Intelligence marking references.
  final pulumi.Input<List<String>?>? objectMarkingRefs,

  /// The pattern used by the Threat Intelligence Indicator. When `patternType` set to `file`, `pattern` must be specified with `&lt;HashName&gt;:&lt;Value&gt;` format, such as `MD5:78ecc5c05cd8b79af480df2f8fba0b9d`.
  required final pulumi.Input<String> pattern,

  /// The type of pattern used by the Threat Intelligence Indicator. Possible values are `domain-name`, `file`, `ipv4-addr`, `ipv6-addr` and `url`.
  required final pulumi.Input<String> patternType,

  /// The version of a Threat Intelligence entity.
  final pulumi.Input<String?>? patternVersion,

  /// Whether the Threat Intelligence entity revoked.
  final pulumi.Input<bool?>? revoked,

  /// Source of the Threat Intelligence Indicator. Changing this forces a new resource to be created.
  required final pulumi.Input<String> source,

  /// Specifies a list of tags of the Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? tags,

  /// Specifies a list of threat types of this Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? threatTypes,

  /// The start of validate date in RFC3339.
  required final pulumi.Input<String> validateFromUtc,

  /// The end of validate date of the Threat Intelligence Indicator in RFC3339 format.
  final pulumi.Input<String?>? validateUntilUtc,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Sentinel Threat Intelligence Indicator to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': ?confidence,
      'createdBy': ?createdBy,
      'description': ?description,
      'displayName': displayName,
      'extension': ?extension,
      'externalReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceIndicatorExternalReference>,
            List<Map<String, dynamic>>
          >(
            externalReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceIndicatorExternalReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'granularMarkings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceIndicatorGranularMarking>,
            List<Map<String, dynamic>>
          >(
            granularMarkings,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceIndicatorGranularMarking,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'killChainPhases':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceIndicatorKillChainPhase>,
            List<Map<String, dynamic>>
          >(
            killChainPhases,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceIndicatorKillChainPhase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'language': ?language,
      'objectMarkingRefs': ?objectMarkingRefs,
      'pattern': pattern,
      'patternType': patternType,
      'patternVersion': ?patternVersion,
      'revoked': ?revoked,
      'source': source,
      'tags': ?tags,
      'threatTypes': ?threatTypes,
      'validateFromUtc': validateFromUtc,
      'validateUntilUtc': ?validateUntilUtc,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeOptionalInput(
        map['confidence'],
        pulumi.decodeInt,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
      ),
      externalReferences: pulumi.decodeOptionalInput(
        map['externalReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceIndicatorExternalReference.fromMap,
        ),
      ),
      granularMarkings: pulumi.decodeOptionalInput(
        map['granularMarkings'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceIndicatorGranularMarking.fromMap,
        ),
      ),
      killChainPhases: pulumi.decodeOptionalInput(
        map['killChainPhases'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceIndicatorKillChainPhase.fromMap,
        ),
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      objectMarkingRefs: pulumi.decodeOptionalInput(
        map['objectMarkingRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeInput(map['patternType'], pulumi.decodeString),
      patternVersion: pulumi.decodeOptionalInput(
        map['patternVersion'],
        pulumi.decodeString,
      ),
      revoked: pulumi.decodeOptionalInput(map['revoked'], pulumi.decodeBool),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threatTypes: pulumi.decodeOptionalInput(
        map['threatTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validateFromUtc: pulumi.decodeInput(
        map['validateFromUtc'],
        pulumi.decodeString,
      ),
      validateUntilUtc: pulumi.decodeOptionalInput(
        map['validateUntilUtc'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
