// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kinesisanalyticsv2_application_snapshot_application_snapshot_args_doc}
/// The set of arguments for ApplicationSnapshot.
/// {@endtemplate}
/// {@macro pulumi_kinesisanalyticsv2_application_snapshot_application_snapshot_args_doc}
class const ApplicationSnapshotArgs({
  /// Name of an existing Kinesis Analytics v2 Application. Note that the application must be running for a snapshot to be created.
  required final pulumi.Input<String> applicationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the application snapshot.
  required final pulumi.Input<String> snapshotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'region': ?region,
      'snapshotName': snapshotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotName: pulumi.decodeInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
    );
  }
}
