// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailContentFilter({
  /// List of banned phrases. Applies to both user inputs and agent responses.
  final pulumi.Input<List<String>?>? bannedContents,

  /// List of banned phrases. Applies only to agent responses.
  final pulumi.Input<List<String>?>? bannedContentsInAgentResponses,

  /// List of banned phrases. Applies only to user inputs.
  final pulumi.Input<List<String>?>? bannedContentsInUserInputs,

  /// If true, diacritics are ignored during matching.
  final pulumi.Input<bool?>? disregardDiacritics,

  /// Match type for the content filter.
  /// Possible values:
  /// SIMPLE_STRING_MATCH
  /// WORD_BOUNDARY_STRING_MATCH
  /// REGEXP_MATCH
  required final pulumi.Input<String> matchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bannedContents': ?bannedContents,
      'bannedContentsInAgentResponses': ?bannedContentsInAgentResponses,
      'bannedContentsInUserInputs': ?bannedContentsInUserInputs,
      'disregardDiacritics': ?disregardDiacritics,
      'matchType': matchType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bannedContents: pulumi.decodeOptionalInput(
        map['bannedContents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bannedContentsInAgentResponses: pulumi.decodeOptionalInput(
        map['bannedContentsInAgentResponses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bannedContentsInUserInputs: pulumi.decodeOptionalInput(
        map['bannedContentsInUserInputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disregardDiacritics: pulumi.decodeOptionalInput(
        map['disregardDiacritics'],
        pulumi.decodeBool,
      ),
      matchType: pulumi.decodeInput(map['matchType'], pulumi.decodeString),
    );
  }
}
