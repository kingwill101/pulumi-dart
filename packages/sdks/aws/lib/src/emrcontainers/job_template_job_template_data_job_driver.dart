// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data_job_driver_spark_sql_job_driver.dart';
import 'job_template_job_template_data_job_driver_spark_submit_job_driver.dart';

class const JobTemplateJobTemplateDataJobDriver({
  /// The job driver for job type.
  final pulumi.Input<JobTemplateJobTemplateDataJobDriverSparkSqlJobDriver?>?
  sparkSqlJobDriver,

  /// The job driver parameters specified for spark submit.
  final pulumi.Input<JobTemplateJobTemplateDataJobDriverSparkSubmitJobDriver?>?
  sparkSubmitJobDriver,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sparkSqlJobDriver':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataJobDriverSparkSqlJobDriver,
            Map<String, dynamic>
          >(sparkSqlJobDriver, (value) => value.toMap()),
      'sparkSubmitJobDriver':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataJobDriverSparkSubmitJobDriver,
            Map<String, dynamic>
          >(sparkSubmitJobDriver, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sparkSqlJobDriver: pulumi.decodeOptionalObjectInput(
        map['sparkSqlJobDriver'],
        JobTemplateJobTemplateDataJobDriverSparkSqlJobDriver.fromMap,
      ),
      sparkSubmitJobDriver: pulumi.decodeOptionalObjectInput(
        map['sparkSubmitJobDriver'],
        JobTemplateJobTemplateDataJobDriverSparkSubmitJobDriver.fromMap,
      ),
    );
  }
}
