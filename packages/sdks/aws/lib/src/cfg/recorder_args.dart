// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recorder_recording_group.dart';
import 'recorder_recording_mode.dart';

/// {@template pulumi_cfg_recorder_recorder_args_doc}
/// The set of arguments for Recorder.
/// {@endtemplate}
/// {@macro pulumi_cfg_recorder_recorder_args_doc}
class const RecorderArgs({
  /// The name of the configuration recorder. Defaults to `default`. Changing it recreates the resource.
  final pulumi.Input<String?>? name,

  /// Recording group - see below.
  final pulumi.Input<RecorderRecordingGroup?>? recordingGroup,

  /// Recording mode - see below.
  final pulumi.Input<RecorderRecordingMode?>? recordingMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role. Used to make read or write requests to the delivery channel and to describe the AWS resources associated with the account. See [AWS Docs](http://docs.aws.amazon.com/config/latest/developerguide/iamrole-permissions.html) for more details.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recordingGroup':
          ?pulumi.Input.mapOptionalInputValue<
            RecorderRecordingGroup,
            Map<String, dynamic>
          >(recordingGroup, (value) => value.toMap()),
      'recordingMode':
          ?pulumi.Input.mapOptionalInputValue<
            RecorderRecordingMode,
            Map<String, dynamic>
          >(recordingMode, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recordingGroup: pulumi.decodeOptionalObjectInput(
        map['recordingGroup'],
        RecorderRecordingGroup.fromMap,
      ),
      recordingMode: pulumi.decodeOptionalObjectInput(
        map['recordingMode'],
        RecorderRecordingMode.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
