// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_source_file.dart';

class const RulesetSource({
  /// `File` set constituting the `Source` bundle.
  /// Structure is documented below.
  required final pulumi.Input<List<RulesetSourceFile>> files,

  /// `Language` of the `Source` bundle. If unspecified, the language will default to `FIREBASE_RULES`. Possible values: LANGUAGE_UNSPECIFIED, FIREBASE_RULES, EVENT_FLOW_TRIGGERS
  ///
  /// - - -
  final pulumi.Input<String?>? language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<RulesetSourceFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  RulesetSourceFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'language': ?language,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(value, RulesetSourceFile.fromMap),
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
    );
  }
}
