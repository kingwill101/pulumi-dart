// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationSnapshot resources.
class const ApplicationSnapshotState({
  /// Name of an existing Kinesis Analytics v2 Application. Note that the application must be running for a snapshot to be created.
  final pulumi.Input<String?>? applicationName,

  /// Current application version ID when the snapshot was created.
  final pulumi.Input<int?>? applicationVersionId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Timestamp of the application snapshot.
  final pulumi.Input<String?>? snapshotCreationTimestamp,

  /// Name of the application snapshot.
  final pulumi.Input<String?>? snapshotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'applicationVersionId': ?applicationVersionId,
      'region': ?region,
      'snapshotCreationTimestamp': ?snapshotCreationTimestamp,
      'snapshotName': ?snapshotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      applicationVersionId: pulumi.decodeOptionalInput(
        map['applicationVersionId'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotCreationTimestamp: pulumi.decodeOptionalInput(
        map['snapshotCreationTimestamp'],
        pulumi.decodeString,
      ),
      snapshotName: pulumi.decodeOptionalInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
    );
  }
}
