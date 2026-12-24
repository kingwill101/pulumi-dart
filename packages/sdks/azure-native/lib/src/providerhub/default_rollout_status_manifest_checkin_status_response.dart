// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The manifest checkin status.
class const DefaultRolloutStatusManifestCheckinStatusResponse({
  /// The commit id.
  final pulumi.Input<String?>? commitId,

  /// Whether the manifest is checked in.
  required final pulumi.Input<bool> isCheckedIn,

  /// The pull request.
  final pulumi.Input<String?>? pullRequest,

  /// The status message.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitId': ?commitId,
      'isCheckedIn': isCheckedIn,
      'pullRequest': ?pullRequest,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitId: pulumi.decodeOptionalInput(
        map['commitId'],
        pulumi.decodeString,
      ),
      isCheckedIn: pulumi.decodeInput(map['isCheckedIn'], pulumi.decodeBool),
      pullRequest: pulumi.decodeOptionalInput(
        map['pullRequest'],
        pulumi.decodeString,
      ),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
