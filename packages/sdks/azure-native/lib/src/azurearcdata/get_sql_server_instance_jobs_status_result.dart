// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_instance_job_status_response.dart';

/// Result data returned by getSqlServerInstanceJobsStatus.
class const GetSqlServerInstanceJobsStatusResult({
  /// The list of jobs status running on the SQL Server instance.
  final List<SqlServerInstanceJobStatusResponse>? jobsStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobsStatus': ?switch (jobsStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SqlServerInstanceJobStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobsStatus: pulumi.decodeOptional(
        map['jobsStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlServerInstanceJobStatusResponse.fromMap,
        ),
      ),
    );
  }
}
