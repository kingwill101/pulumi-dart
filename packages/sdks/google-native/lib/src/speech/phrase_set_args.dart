// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'phrase.dart';

/// {@template pulumi_speech_v1_phrase_set_args_doc}
/// The set of arguments for PhraseSet.
/// {@endtemplate}
/// {@macro pulumi_speech_v1_phrase_set_args_doc}
class const PhraseSetArgs({
  /// Hint Boost. Positive value will increase the probability that a specific phrase will be recognized over other similar sounding phrases. The higher the boost, the higher the chance of false positive recognition as well. Negative boost values would correspond to anti-biasing. Anti-biasing is not enabled, so negative boost will simply be ignored. Though `boost` can accept a wide range of positive values, most use cases are best served with values between 0 (exclusive) and 20. We recommend using a binary search approach to finding the optimal value for your use case as well as adding phrases both with and without boost to your requests.
  final pulumi.Input<double?>? boost,
  final pulumi.Input<String?>? location,

  /// The resource name of the phrase set.
  final pulumi.Input<String?>? name,

  /// The ID to use for the phrase set, which will become the final component of the phrase set's resource name. This value should restrict to letters, numbers, and hyphens, with the first character a letter, the last a letter or a number, and be 4-63 characters.
  required final pulumi.Input<String> phraseSetId,

  /// A list of word and phrases.
  final pulumi.Input<List<Phrase>?>? phrases,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boost': ?boost,
      'location': ?location,
      'name': ?name,
      'phraseSetId': phraseSetId,
      'phrases':
          ?pulumi.Input.mapOptionalInputValue<
            List<Phrase>,
            List<Map<String, dynamic>>
          >(
            phrases,
            (value) => pulumi.Input.encodeList<Phrase, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boost: pulumi.decodeOptionalInput(map['boost'], pulumi.decodeNumber),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phraseSetId: pulumi.decodeInput(map['phraseSetId'], pulumi.decodeString),
      phrases: pulumi.decodeOptionalInput(
        map['phrases'],
        (value) => pulumi.decodeObjectList(value, Phrase.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
