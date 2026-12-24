// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_release_config_recent_scheduled_release_record_error_status.dart';

class const RepositoryReleaseConfigRecentScheduledReleaseRecord({
  /// (Output)
  /// The name of the created compilation result, if one was successfully created. Must be in the format projects/*/locations/*/repositories/*/compilationResults/*.
  final pulumi.Input<String?>? compilationResult,

  /// (Output)
  /// The error status encountered upon this attempt to create the compilation result, if the attempt was unsuccessful.
  /// Structure is documented below.
  final pulumi.Input<
    List<RepositoryReleaseConfigRecentScheduledReleaseRecordErrorStatus>?
  >?
  errorStatuses,

  /// (Output)
  /// The timestamp of this release attempt.
  final pulumi.Input<String?>? releaseTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compilationResult': ?compilationResult,
      'errorStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RepositoryReleaseConfigRecentScheduledReleaseRecordErrorStatus
            >,
            List<Map<String, dynamic>>
          >(
            errorStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryReleaseConfigRecentScheduledReleaseRecordErrorStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'releaseTime': ?releaseTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compilationResult: pulumi.decodeOptionalInput(
        map['compilationResult'],
        pulumi.decodeString,
      ),
      errorStatuses: pulumi.decodeOptionalInput(
        map['errorStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryReleaseConfigRecentScheduledReleaseRecordErrorStatus
              .fromMap,
        ),
      ),
      releaseTime: pulumi.decodeOptionalInput(
        map['releaseTime'],
        pulumi.decodeString,
      ),
    );
  }
}
