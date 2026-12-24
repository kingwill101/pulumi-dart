// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of commit
class const CommitPropertiesResponse({
  /// List of active locations.
  required final pulumi.Input<List<String>> activeLocations,

  /// Commit Type.
  required final pulumi.Input<String> commitType,

  /// List of configuration IDs.
  final pulumi.Input<List<String>?>? configurationIds,

  /// A description of the commit.
  final pulumi.Input<String?>? description,

  /// A value that, when changed, forces the commit to be re-evaluated and redeployed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Unique identifier for this resource.
  required final pulumi.Input<String> resourceGuid,

  /// List of target locations.
  required final pulumi.Input<List<String>> targetLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocations': activeLocations,
      'commitType': commitType,
      'configurationIds': ?configurationIds,
      'description': ?description,
      'forceUpdateTag': ?forceUpdateTag,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'targetLocations': targetLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeLocations: pulumi.decodeInput(
        map['activeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commitType: pulumi.decodeInput(map['commitType'], pulumi.decodeString),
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      targetLocations: pulumi.decodeInput(
        map['targetLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
