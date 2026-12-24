import 'package:pulumi/pulumi.dart' as pulumi;

import 'ttl_schedule_args.dart';

/// A scheduled stack destroy run.
///
/// ## Import
///
/// This resource can be imported using its `id`, which has the format `{organization}/{project}/{stack}/ttl/{scheduleId}`, e.g.,
///
/// ```sh
///  $ pulumi import pulumiservice:index:TtlSchedule my-ttl-schedule my-org/my-project/my-stack/ttl/7d3c5e1a-0f8b-4b26-a9d4-3e6f2b8c1a59
/// ```
///
/// The Pulumi Cloud console doesn't show the schedule ID. List it with the [Pulumi Cloud REST API](https://www.pulumi.com/docs/reference/cloud-rest-api/):
///
/// ```sh
/// curl -s -H "Authorization: token $PULUMI_ACCESS_TOKEN" \
///   https://api.pulumi.com/api/stacks/my-org/my-project/my-stack/deployments/schedules | jq '.schedules[]'
/// ```
class TtlSchedule extends pulumi.CustomResource {
  /// True if the stack and all associated history and settings should be deleted.
  late final pulumi.Output<bool> deleteAfterDestroy;

  /// Organization name.
  late final pulumi.Output<String> organization;

  /// Project name.
  late final pulumi.Output<String> project;

  /// Schedule ID of the created schedule, assigned by Pulumi Cloud.
  late final pulumi.Output<String> scheduleId;

  /// Stack name.
  late final pulumi.Output<String> stack;

  /// The time at which the schedule should run, in ISO 8601 format. Eg: 2020-01-01T00:00:00Z.
  late final pulumi.Output<String> timestamp;

  /// Creates a new [TtlSchedule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TtlSchedule]. {@macro pulumi_index_ttl_schedule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TtlSchedule(
    String name, {
    TtlScheduleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'pulumiservice:index:TtlSchedule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           replaceOnChanges: ['organization', 'project', 'stack', 'timestamp'],
         ).merge(options),
       ) {
    deleteAfterDestroy = registerOutput<bool>('deleteAfterDestroy');
    organization = registerOutput<String>('organization');
    project = registerOutput<String>('project');
    scheduleId = registerOutput<String>('scheduleId');
    stack = registerOutput<String>('stack');
    timestamp = registerOutput<String>('timestamp');
  }

  /// Creates a typed reference to an existing [TtlSchedule] resource.
  TtlSchedule.reference(String urn)
    : super(
        'pulumiservice:index:TtlSchedule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    deleteAfterDestroy = registerOutput<bool>('deleteAfterDestroy');
    organization = registerOutput<String>('organization');
    project = registerOutput<String>('project');
    scheduleId = registerOutput<String>('scheduleId');
    stack = registerOutput<String>('stack');
    timestamp = registerOutput<String>('timestamp');
  }
}
