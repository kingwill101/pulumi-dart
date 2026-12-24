// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_command.dart';
import 'job_execution_property.dart';
import 'job_notification_property.dart';
import 'job_source_control_details.dart';

/// Input properties used for looking up and filtering Job resources.
class const JobState({
  /// ARN of Glue Job
  final pulumi.Input<String?>? arn,

  /// Command of the job. Defined below.
  final pulumi.Input<JobCommand?>? command,

  /// List of connections used for this job.
  final pulumi.Input<List<String>?>? connections,

  /// Map of default arguments for this job. You can specify arguments here that your own job-execution script consumes, as well as arguments that AWS Glue itself consumes. For information about how to specify and consume your own Job arguments, see the [Calling AWS Glue APIs in Python](http://docs.aws.amazon.com/glue/latest/dg/aws-glue-programming-python-calling.html) topic in the developer guide. For information about the key-value pairs that AWS Glue consumes to set up your job, see the [Special Parameters Used by AWS Glue](http://docs.aws.amazon.com/glue/latest/dg/aws-glue-programming-python-glue-arguments.html) topic in the developer guide.
  final pulumi.Input<Map<String, String>?>? defaultArguments,

  /// Description of the job.
  final pulumi.Input<String?>? description,

  /// Execution class for the job. The standard execution class is ideal for time-sensitive workloads that require fast job startup and dedicated resources. Valid value: `FLEX`, `STANDARD`.
  final pulumi.Input<String?>? executionClass,

  /// Execution property of the job. Defined below.
  final pulumi.Input<JobExecutionProperty?>? executionProperty,

  /// Version of glue to use, for example "1.0". Ray jobs should set this to 4.0 or greater. For information about available versions, see the [AWS Glue Release Notes](https://docs.aws.amazon.com/glue/latest/dg/release-notes.html).
  final pulumi.Input<String?>? glueVersion,

  /// How a job was created. Valid values are `SCRIPT`, `NOTEBOOK` and `VISUAL`.
  final pulumi.Input<String?>? jobMode,

  /// Whether job run queuing is enabled for the job runs for this job. A value of true means job run queuing is enabled for the job runs. If false or not populated, the job runs will not be considered for queueing.
  final pulumi.Input<bool?>? jobRunQueuingEnabled,

  /// Day of the week and hour for the maintenance window for streaming jobs.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Maximum number of AWS Glue data processing units (DPUs) that can be allocated when this job runs. `Required` when `pythonshell` is set, accept either `0.0625` or `1.0`. Use `numberOfWorkers` and `workerType` arguments instead with `glueVersion` `2.0` and above.
  final pulumi.Input<double?>? maxCapacity,

  /// Maximum number of times to retry this job if it fails.
  final pulumi.Input<int?>? maxRetries,

  /// Name you assign to this job. It must be unique in your account.
  final pulumi.Input<String?>? name,

  /// Non-overridable arguments for this job, specified as name-value pairs.
  final pulumi.Input<Map<String, String>?>? nonOverridableArguments,

  /// Notification property of the job. Defined below.
  final pulumi.Input<JobNotificationProperty?>? notificationProperty,

  /// Number of workers of a defined workerType that are allocated when a job runs.
  final pulumi.Input<int?>? numberOfWorkers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role associated with this job.
  final pulumi.Input<String?>? roleArn,

  /// Name of the Security Configuration to be associated with the job.
  final pulumi.Input<String?>? securityConfiguration,

  /// Details for a source control configuration for a job, allowing synchronization of job artifacts to or from a remote repository. Defined below.
  final pulumi.Input<JobSourceControlDetails?>? sourceControlDetails,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Job timeout in minutes. The default is 2880 minutes (48 hours) for `glueetl` and `pythonshell` jobs, and 0 (unlimited) for `gluestreaming` jobs. Leave this attribute argument unconfigured for `glueray` jobs.
  final pulumi.Input<int?>? timeout,

  /// Type of predefined worker that is allocated when a job runs. Valid values: `Standard`, `G.1X`, `G.2X`, `G.025X`, `G.4X`, `G.8X`, `G.12X`, `G.16X`, `R.1X`, `R.2X`, `R.4X`, `R.8X`, `Z.2X` (Ray jobs). See the [AWS documentation](https://docs.aws.amazon.com/glue/latest/dg/worker-types.html) for details.
  final pulumi.Input<String?>? workerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'command':
          ?pulumi.Input.mapOptionalInputValue<JobCommand, Map<String, dynamic>>(
            command,
            (value) => value.toMap(),
          ),
      'connections': ?connections,
      'defaultArguments': ?defaultArguments,
      'description': ?description,
      'executionClass': ?executionClass,
      'executionProperty':
          ?pulumi.Input.mapOptionalInputValue<
            JobExecutionProperty,
            Map<String, dynamic>
          >(executionProperty, (value) => value.toMap()),
      'glueVersion': ?glueVersion,
      'jobMode': ?jobMode,
      'jobRunQueuingEnabled': ?jobRunQueuingEnabled,
      'maintenanceWindow': ?maintenanceWindow,
      'maxCapacity': ?maxCapacity,
      'maxRetries': ?maxRetries,
      'name': ?name,
      'nonOverridableArguments': ?nonOverridableArguments,
      'notificationProperty':
          ?pulumi.Input.mapOptionalInputValue<
            JobNotificationProperty,
            Map<String, dynamic>
          >(notificationProperty, (value) => value.toMap()),
      'numberOfWorkers': ?numberOfWorkers,
      'region': ?region,
      'roleArn': ?roleArn,
      'securityConfiguration': ?securityConfiguration,
      'sourceControlDetails':
          ?pulumi.Input.mapOptionalInputValue<
            JobSourceControlDetails,
            Map<String, dynamic>
          >(sourceControlDetails, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeout': ?timeout,
      'workerType': ?workerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      command: pulumi.decodeOptionalObjectInput(
        map['command'],
        JobCommand.fromMap,
      ),
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultArguments: pulumi.decodeOptionalInput(
        map['defaultArguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionClass: pulumi.decodeOptionalInput(
        map['executionClass'],
        pulumi.decodeString,
      ),
      executionProperty: pulumi.decodeOptionalObjectInput(
        map['executionProperty'],
        JobExecutionProperty.fromMap,
      ),
      glueVersion: pulumi.decodeOptionalInput(
        map['glueVersion'],
        pulumi.decodeString,
      ),
      jobMode: pulumi.decodeOptionalInput(map['jobMode'], pulumi.decodeString),
      jobRunQueuingEnabled: pulumi.decodeOptionalInput(
        map['jobRunQueuingEnabled'],
        pulumi.decodeBool,
      ),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeNumber,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nonOverridableArguments: pulumi.decodeOptionalInput(
        map['nonOverridableArguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      notificationProperty: pulumi.decodeOptionalObjectInput(
        map['notificationProperty'],
        JobNotificationProperty.fromMap,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      sourceControlDetails: pulumi.decodeOptionalObjectInput(
        map['sourceControlDetails'],
        JobSourceControlDetails.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      workerType: pulumi.decodeOptionalInput(
        map['workerType'],
        pulumi.decodeString,
      ),
    );
  }
}
