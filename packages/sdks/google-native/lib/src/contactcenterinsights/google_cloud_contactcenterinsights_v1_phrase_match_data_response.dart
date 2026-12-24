// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data for a matched phrase matcher. Represents information identifying a phrase matcher for a given match.
class const GoogleCloudContactcenterinsightsV1PhraseMatchDataResponse({
  /// The human-readable name of the phrase matcher.
  required final pulumi.Input<String> displayName,

  /// The unique identifier (the resource name) of the phrase matcher.
  required final pulumi.Input<String> phraseMatcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'phraseMatcher': phraseMatcher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      phraseMatcher: pulumi.decodeInput(
        map['phraseMatcher'],
        pulumi.decodeString,
      ),
    );
  }
}
