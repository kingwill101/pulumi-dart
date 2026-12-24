// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the InMage agent.
class const InMageAgentDetailsResponse({
  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// A value indicating whether installed agent needs to be updated.
  final pulumi.Input<String?>? agentUpdateStatus,

  /// The agent version.
  final pulumi.Input<String?>? agentVersion,

  /// A value indicating whether reboot is required after update is applied.
  final pulumi.Input<String?>? postUpdateRebootStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentExpiryDate': ?agentExpiryDate,
      'agentUpdateStatus': ?agentUpdateStatus,
      'agentVersion': ?agentVersion,
      'postUpdateRebootStatus': ?postUpdateRebootStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentExpiryDate: pulumi.decodeOptionalInput(
        map['agentExpiryDate'],
        pulumi.decodeString,
      ),
      agentUpdateStatus: pulumi.decodeOptionalInput(
        map['agentUpdateStatus'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      postUpdateRebootStatus: pulumi.decodeOptionalInput(
        map['postUpdateRebootStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
