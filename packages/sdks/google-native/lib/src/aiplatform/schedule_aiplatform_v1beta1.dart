import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_create_pipeline_job_request_response.dart';
import 'google_cloud_aiplatform_v1beta1_schedule_run_response_response.dart';
import 'schedule_aiplatform_v1beta1_args.dart';

/// Creates a Schedule.
class ScheduleAiplatformV1beta1 extends pulumi.CustomResource {
  /// Optional. Whether new scheduled runs can be queued when max_concurrent_runs limit is reached. If set to true, new runs will be queued instead of skipped. Default to false.
  late final pulumi.Output<bool> allowQueueing;

  /// Whether to backfill missed runs when the schedule is resumed from PAUSED state. If set to true, all missed runs will be scheduled. New runs will be scheduled after the backfill is complete. Default to false.
  late final pulumi.Output<bool> catchUp;

  /// Request for PipelineService.CreatePipelineJob. CreatePipelineJobRequest.parent field is required (format: projects/{project}/locations/{location}).
  late final pulumi.Output<
    GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse
  >
  createPipelineJobRequest;

  /// Timestamp when this Schedule was created.
  late final pulumi.Output<String> createTime;

  /// Cron schedule (https://en.wikipedia.org/wiki/Cron) to launch scheduled runs. To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or "TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database. For example, "CRON_TZ=America/New_York 1 * * * *", or "TZ=America/New_York 1 * * * *".
  late final pulumi.Output<String> cron;

  /// User provided name of the Schedule. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  late final pulumi.Output<String> displayName;

  /// Optional. Timestamp after which no new runs can be scheduled. If specified, The schedule will be completed when either end_time is reached or when scheduled_run_count &gt;= max_run_count. If not specified, new runs will keep getting scheduled until this Schedule is paused or deleted. Already scheduled runs will be allowed to complete. Unset if not specified.
  late final pulumi.Output<String> endTime;

  /// Timestamp when this Schedule was last paused. Unset if never paused.
  late final pulumi.Output<String> lastPauseTime;

  /// Timestamp when this Schedule was last resumed. Unset if never resumed from pause.
  late final pulumi.Output<String> lastResumeTime;

  /// Response of the last scheduled run. This is the response for starting the scheduled requests and not the execution of the operations/jobs created by the requests (if applicable). Unset if no run has been scheduled yet.
  late final pulumi.Output<
    GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse
  >
  lastScheduledRunResponse;
  late final pulumi.Output<String> location;

  /// Maximum number of runs that can be started concurrently for this Schedule. This is the limit for starting the scheduled requests and not the execution of the operations/jobs created by the requests (if applicable).
  late final pulumi.Output<String> maxConcurrentRunCount;

  /// Optional. Maximum run count of the schedule. If specified, The schedule will be completed when either started_run_count &gt;= max_run_count or when end_time is reached. If not specified, new runs will keep getting scheduled until this Schedule is paused or deleted. Already scheduled runs will be allowed to complete. Unset if not specified.
  late final pulumi.Output<String> maxRunCount;

  /// Immutable. The resource name of the Schedule.
  late final pulumi.Output<String> name;

  /// Timestamp when this Schedule should schedule the next run. Having a next_run_time in the past means the runs are being started behind schedule.
  late final pulumi.Output<String> nextRunTime;
  late final pulumi.Output<String> project;

  /// Optional. Timestamp after which the first run can be scheduled. Default to Schedule create time if not specified.
  late final pulumi.Output<String> startTime;

  /// The number of runs started by this schedule.
  late final pulumi.Output<String> startedRunCount;

  /// The state of this Schedule.
  late final pulumi.Output<String> state;

  /// Timestamp when this Schedule was updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ScheduleAiplatformV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ScheduleAiplatformV1beta1]. {@macro pulumi_aiplatform_v1beta1_schedule_aiplatform_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ScheduleAiplatformV1beta1(
    String name, {
    ScheduleAiplatformV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:aiplatform/v1beta1:Schedule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project'],
         ).merge(options),
       ) {
    allowQueueing = registerOutput<bool>('allowQueueing');
    catchUp = registerOutput<bool>('catchUp');
    createPipelineJobRequest =
        registerOutput<
          GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse
        >(
          'createPipelineJobRequest',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse
                .fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    cron = registerOutput<String>('cron');
    displayName = registerOutput<String>('displayName');
    endTime = registerOutput<String>('endTime');
    lastPauseTime = registerOutput<String>('lastPauseTime');
    lastResumeTime = registerOutput<String>('lastResumeTime');
    lastScheduledRunResponse =
        registerOutput<GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse>(
          'lastScheduledRunResponse',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    maxConcurrentRunCount = registerOutput<String>('maxConcurrentRunCount');
    maxRunCount = registerOutput<String>('maxRunCount');
    this.name = registerOutput<String>('name');
    nextRunTime = registerOutput<String>('nextRunTime');
    project = registerOutput<String>('project');
    startTime = registerOutput<String>('startTime');
    startedRunCount = registerOutput<String>('startedRunCount');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ScheduleAiplatformV1beta1] resource.
  ScheduleAiplatformV1beta1.reference(String urn)
    : super(
        'google-native:aiplatform/v1beta1:Schedule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    allowQueueing = registerOutput<bool>('allowQueueing');
    catchUp = registerOutput<bool>('catchUp');
    createPipelineJobRequest =
        registerOutput<
          GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse
        >(
          'createPipelineJobRequest',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1beta1CreatePipelineJobRequestResponse
                .fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    cron = registerOutput<String>('cron');
    displayName = registerOutput<String>('displayName');
    endTime = registerOutput<String>('endTime');
    lastPauseTime = registerOutput<String>('lastPauseTime');
    lastResumeTime = registerOutput<String>('lastResumeTime');
    lastScheduledRunResponse =
        registerOutput<GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse>(
          'lastScheduledRunResponse',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudAiplatformV1beta1ScheduleRunResponseResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    maxConcurrentRunCount = registerOutput<String>('maxConcurrentRunCount');
    maxRunCount = registerOutput<String>('maxRunCount');
    name = registerOutput<String>('name');
    nextRunTime = registerOutput<String>('nextRunTime');
    project = registerOutput<String>('project');
    startTime = registerOutput<String>('startTime');
    startedRunCount = registerOutput<String>('startedRunCount');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }
}
