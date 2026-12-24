// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of commit
class const CommitProperties({
  /// Commit Type.
  required final pulumi.Input<dynamic> commitType,

  /// List of configuration IDs.
  final pulumi.Input<List<String>?>? configurationIds,

  /// A description of the commit.
  final pulumi.Input<String?>? description,

  /// A value that, when changed, forces the commit to be re-evaluated and redeployed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// List of target locations.
  required final pulumi.Input<List<String>> targetLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitType': commitType,
      'configurationIds': ?configurationIds,
      'description': ?description,
      'forceUpdateTag': ?forceUpdateTag,
      'targetLocations': targetLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitType: pulumi.decodeInput(map['commitType'], (value) => value),
      configurationIds: pulumi.decodeOptionalInput(
        map['configurationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      targetLocations: pulumi.decodeInput(
        map['targetLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
