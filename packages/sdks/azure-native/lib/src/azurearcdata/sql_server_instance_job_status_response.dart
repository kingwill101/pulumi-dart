// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'background_job_response.dart';
import 'sequencer_action_response.dart';

/// The status of the job running on the SQL Server instance.
class const SqlServerInstanceJobStatusResponse({
  /// The background job details.
  final pulumi.Input<BackgroundJobResponse?>? backgroundJob,

  /// The unique identifier of the job.
  final pulumi.Input<String?>? id,

  /// The name of the SQL Server instance.
  final pulumi.Input<String?>? instanceName,

  /// The exception message if the job failed.
  final pulumi.Input<String?>? jobException,

  /// The status of the job.
  final pulumi.Input<String?>? jobStatus,

  /// The list of sequencer actions.
  final pulumi.Input<List<SequencerActionResponse>?>? sequencerActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundJob':
          ?pulumi.Input.mapOptionalInputValue<
            BackgroundJobResponse,
            Map<String, dynamic>
          >(backgroundJob, (value) => value.toMap()),
      'id': ?id,
      'instanceName': ?instanceName,
      'jobException': ?jobException,
      'jobStatus': ?jobStatus,
      'sequencerActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SequencerActionResponse>,
            List<Map<String, dynamic>>
          >(
            sequencerActions,
            (value) =>
                pulumi.Input.encodeList<
                  SequencerActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundJob: pulumi.decodeOptionalObjectInput(
        map['backgroundJob'],
        BackgroundJobResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      jobException: pulumi.decodeOptionalInput(
        map['jobException'],
        pulumi.decodeString,
      ),
      jobStatus: pulumi.decodeOptionalInput(
        map['jobStatus'],
        pulumi.decodeString,
      ),
      sequencerActions: pulumi.decodeOptionalInput(
        map['sequencerActions'],
        (value) =>
            pulumi.decodeObjectList(value, SequencerActionResponse.fromMap),
      ),
    );
  }
}
