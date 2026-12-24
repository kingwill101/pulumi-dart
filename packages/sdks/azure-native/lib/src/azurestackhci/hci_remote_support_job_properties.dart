// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the properties of a remote support job for HCI.
class const HciRemoteSupportJobProperties({
  /// Remote support access level.
  required final pulumi.Input<dynamic> accessLevel,

  /// Deployment mode to trigger job.
  final pulumi.Input<dynamic>? deploymentMode,

  /// Remote support expiration timestamp.
  required final pulumi.Input<String> expirationTimestamp,

  /// Job Type supported.
  /// Expected value is 'RemoteSupport'.
  required final pulumi.Input<String> jobType,

  /// Remote support type.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': accessLevel,
      'deploymentMode': ?deploymentMode,
      'expirationTimestamp': expirationTimestamp,
      'jobType': jobType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeInput(map['accessLevel'], (value) => value),
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      expirationTimestamp: pulumi.decodeInput(
        map['expirationTimestamp'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
