// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_speech_v1_get_phrase_set_args_doc}
/// Arguments for getPhraseSet.
/// {@endtemplate}
/// {@macro pulumi_speech_v1_get_phrase_set_args_doc}
class const GetPhraseSetArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> phraseSetId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'phraseSetId': phraseSetId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      phraseSetId: pulumi.decodeInput(map['phraseSetId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
