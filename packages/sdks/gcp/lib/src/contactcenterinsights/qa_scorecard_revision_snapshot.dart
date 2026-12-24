// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaScorecardRevisionSnapshot({
  /// (Output)
  /// The time at which this scorecard was created.
  final pulumi.Input<String?>? createTime,

  /// A text description explaining the intent of the scorecard.
  final pulumi.Input<String?>? description,

  /// The user-specified display name of the scorecard.
  final pulumi.Input<String?>? displayName,

  /// Whether the scorecard is the default one for the project.
  /// A default scorecard cannot be deleted and will always appear first in
  /// scorecard selector.
  final pulumi.Input<bool?>? isDefault,

  /// (Output)
  /// Identifier. The scorecard name.
  /// Format:
  /// projects/{project}/locations/{location}/qaScorecards/{qa_scorecard}
  final pulumi.Input<String?>? name,

  /// Possible values:
  /// QA_SCORECARD_SOURCE_CUSTOMER_DEFINED
  /// QA_SCORECARD_SOURCE_DISCOVERY_ENGINE
  final pulumi.Input<String?>? source,

  /// (Output)
  /// The most recent time at which the scorecard was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'isDefault': ?isDefault,
      'name': ?name,
      'source': ?source,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
