// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_phrase_match_rule_group.dart';
import 'phrase_matcher_role_match.dart';
import 'phrase_matcher_type.dart';

/// {@template pulumi_contactcenterinsights_v1_phrase_matcher_args_doc}
/// The set of arguments for PhraseMatcher.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_phrase_matcher_args_doc}
class const PhraseMatcherArgs({
  /// Applies the phrase matcher only when it is active.
  final pulumi.Input<bool?>? active,

  /// The human-readable name of the phrase matcher.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,

  /// The resource name of the phrase matcher. Format: projects/{project}/locations/{location}/phraseMatchers/{phrase_matcher}
  final pulumi.Input<String?>? name,

  /// A list of phase match rule groups that are included in this matcher.
  final pulumi.Input<
    List<GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroup>?
  >?
  phraseMatchRuleGroups,
  final pulumi.Input<String?>? project,

  /// The role whose utterances the phrase matcher should be matched against. If the role is ROLE_UNSPECIFIED it will be matched against any utterances in the transcript.
  final pulumi.Input<PhraseMatcherRoleMatch?>? roleMatch,

  /// The type of this phrase matcher.
  required final pulumi.Input<PhraseMatcherType> type,

  /// The customized version tag to use for the phrase matcher. If not specified, it will default to `revision_id`.
  final pulumi.Input<String?>? versionTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'phraseMatchRuleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroup>,
            List<Map<String, dynamic>>
          >(
            phraseMatchRuleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'roleMatch':
          ?pulumi.Input.mapOptionalInputValue<PhraseMatcherRoleMatch, String>(
            roleMatch,
            (value) => value.wireValue,
          ),
      'type': pulumi.Input.mapInputValue<PhraseMatcherType, String>(
        type,
        (value) => value.wireValue,
      ),
      'versionTag': ?versionTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phraseMatchRuleGroups: pulumi.decodeOptionalInput(
        map['phraseMatchRuleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroup.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      roleMatch: pulumi.decodeEnumOptionalInput(
        map['roleMatch'],
        PhraseMatcherRoleMatch.fromValue,
      ),
      type: pulumi.decodeEnumInput(map['type'], PhraseMatcherType.fromValue),
      versionTag: pulumi.decodeOptionalInput(
        map['versionTag'],
        pulumi.decodeString,
      ),
    );
  }
}
