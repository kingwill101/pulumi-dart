// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_intelligence_indicator_external_reference.dart';
import 'threat_intelligence_indicator_granular_marking.dart';
import 'threat_intelligence_indicator_kill_chain_phase.dart';
import 'threat_intelligence_indicator_parsed_pattern.dart';

/// Input properties used for looking up and filtering ThreatIntelligenceIndicator resources.
class const ThreatIntelligenceIndicatorState({
  /// Confidence levels of the Threat Intelligence Indicator.
  final pulumi.Input<int?>? confidence,

  /// The creator of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? createdBy,

  /// The date of this Threat Intelligence Indicator created.
  final pulumi.Input<String?>? createdOn,

  /// Whether the Threat Intelligence entity is defanged?
  final pulumi.Input<bool?>? defanged,

  /// The description of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? description,

  /// The display name of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? displayName,

  /// The extension config of the Threat Intelligence Indicator in JSON format.
  final pulumi.Input<String?>? extension,

  /// The external ID of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? externalId,

  /// the External last updated time in UTC.
  final pulumi.Input<String?>? externalLastUpdatedTimeUtc,

  /// One or more `externalReference` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorExternalReference>?>?
  externalReferences,

  /// One or more `granularMarking` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorGranularMarking>?>?
  granularMarkings,

  /// The guid of this Sentinel Threat Intelligence Indicator.
  final pulumi.Input<String?>? guid,

  /// A list of indicator types of this Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? indicatorTypes,

  /// One or more `killChainPhase` blocks as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorKillChainPhase>?>?
  killChainPhases,

  /// The language of the Threat Intelligence Indicator.
  final pulumi.Input<String?>? language,

  /// The last updated time of the Threat Intelligence Indicator in UTC.
  final pulumi.Input<String?>? lastUpdatedTimeUtc,

  /// Specifies a list of Threat Intelligence marking references.
  final pulumi.Input<List<String>?>? objectMarkingRefs,

  /// A `parsedPattern` block as defined below.
  final pulumi.Input<List<ThreatIntelligenceIndicatorParsedPattern>?>?
  parsedPatterns,

  /// The pattern used by the Threat Intelligence Indicator. When `patternType` set to `file`, `pattern` must be specified with `&lt;HashName&gt;:&lt;Value&gt;` format, such as `MD5:78ecc5c05cd8b79af480df2f8fba0b9d`.
  final pulumi.Input<String?>? pattern,

  /// The type of pattern used by the Threat Intelligence Indicator. Possible values are `domain-name`, `file`, `ipv4-addr`, `ipv6-addr` and `url`.
  final pulumi.Input<String?>? patternType,

  /// The version of a Threat Intelligence entity.
  final pulumi.Input<String?>? patternVersion,

  /// Whether the Threat Intelligence entity revoked.
  final pulumi.Input<bool?>? revoked,

  /// Source of the Threat Intelligence Indicator. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? source,

  /// Specifies a list of tags of the Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? tags,

  /// Specifies a list of threat types of this Threat Intelligence Indicator.
  final pulumi.Input<List<String>?>? threatTypes,

  /// The start of validate date in RFC3339.
  final pulumi.Input<String?>? validateFromUtc,

  /// The end of validate date of the Threat Intelligence Indicator in RFC3339 format.
  final pulumi.Input<String?>? validateUntilUtc,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Sentinel Threat Intelligence Indicator to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': ?confidence,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'defanged': ?defanged,
      'description': ?description,
      'displayName': ?displayName,
      'extension': ?extension,
      'externalId': ?externalId,
      'externalLastUpdatedTimeUtc': ?externalLastUpdatedTimeUtc,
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
      'guid': ?guid,
      'indicatorTypes': ?indicatorTypes,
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
      'lastUpdatedTimeUtc': ?lastUpdatedTimeUtc,
      'objectMarkingRefs': ?objectMarkingRefs,
      'parsedPatterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThreatIntelligenceIndicatorParsedPattern>,
            List<Map<String, dynamic>>
          >(
            parsedPatterns,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatIntelligenceIndicatorParsedPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pattern': ?pattern,
      'patternType': ?patternType,
      'patternVersion': ?patternVersion,
      'revoked': ?revoked,
      'source': ?source,
      'tags': ?tags,
      'threatTypes': ?threatTypes,
      'validateFromUtc': ?validateFromUtc,
      'validateUntilUtc': ?validateUntilUtc,
      'workspaceId': ?workspaceId,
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
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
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
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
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
      guid: pulumi.decodeOptionalInput(map['guid'], pulumi.decodeString),
      indicatorTypes: pulumi.decodeOptionalInput(
        map['indicatorTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      lastUpdatedTimeUtc: pulumi.decodeOptionalInput(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      objectMarkingRefs: pulumi.decodeOptionalInput(
        map['objectMarkingRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parsedPatterns: pulumi.decodeOptionalInput(
        map['parsedPatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreatIntelligenceIndicatorParsedPattern.fromMap,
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
      revoked: pulumi.decodeOptionalInput(map['revoked'], pulumi.decodeBool),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threatTypes: pulumi.decodeOptionalInput(
        map['threatTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validateFromUtc: pulumi.decodeOptionalInput(
        map['validateFromUtc'],
        pulumi.decodeString,
      ),
      validateUntilUtc: pulumi.decodeOptionalInput(
        map['validateUntilUtc'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
