import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_args.dart';
import 'schedule_state.dart';

/// Provides an AutoScaling Schedule resource.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const foobar = new aws.autoscaling.Group("foobar", {
///     availabilityZones: ["us-west-2a"],
///     name: "test-foobar5",
///     maxSize: 1,
///     minSize: 1,
///     healthCheckGracePeriod: 300,
///     healthCheckType: "ELB",
///     forceDelete: true,
///     terminationPolicies: ["OldestInstance"],
/// });
/// const foobarSchedule = new aws.autoscaling.Schedule("foobar", {
///     scheduledActionName: "foobar",
///     minSize: 0,
///     maxSize: 1,
///     desiredCapacity: 0,
///     startTime: "2016-12-11T18:00:00Z",
///     endTime: "2016-12-12T06:00:00Z",
///     autoscalingGroupName: foobar.name,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// foobar = aws.autoscaling.Group("foobar",
///     availability_zones=["us-west-2a"],
///     name="test-foobar5",
///     max_size=1,
///     min_size=1,
///     health_check_grace_period=300,
///     health_check_type="ELB",
///     force_delete=True,
///     termination_policies=["OldestInstance"])
/// foobar_schedule = aws.autoscaling.Schedule("foobar",
///     scheduled_action_name="foobar",
///     min_size=0,
///     max_size=1,
///     desired_capacity=0,
///     start_time="2016-12-11T18:00:00Z",
///     end_time="2016-12-12T06:00:00Z",
///     autoscaling_group_name=foobar.name)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var foobar = new Aws.AutoScaling.Group("foobar", new()
///     {
///         AvailabilityZones = new[]
///         {
///             "us-west-2a",
///         },
///         Name = "test-foobar5",
///         MaxSize = 1,
///         MinSize = 1,
///         HealthCheckGracePeriod = 300,
///         HealthCheckType = "ELB",
///         ForceDelete = true,
///         TerminationPolicies = new[]
///         {
///             "OldestInstance",
///         },
///     });
///
///     var foobarSchedule = new Aws.AutoScaling.Schedule("foobar", new()
///     {
///         ScheduledActionName = "foobar",
///         MinSize = 0,
///         MaxSize = 1,
///         DesiredCapacity = 0,
///         StartTime = "2016-12-11T18:00:00Z",
///         EndTime = "2016-12-12T06:00:00Z",
///         AutoscalingGroupName = foobar.Name,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/autoscaling"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		foobar, err := autoscaling.NewGroup(ctx, "foobar", &autoscaling.GroupArgs{
/// 			AvailabilityZones: pulumi.StringArray{
/// 				pulumi.String("us-west-2a"),
/// 			},
/// 			Name:                   pulumi.String("test-foobar5"),
/// 			MaxSize:                pulumi.Int(1),
/// 			MinSize:                pulumi.Int(1),
/// 			HealthCheckGracePeriod: pulumi.Int(300),
/// 			HealthCheckType:        pulumi.String("ELB"),
/// 			ForceDelete:            pulumi.Bool(true),
/// 			TerminationPolicies: pulumi.StringArray{
/// 				pulumi.String("OldestInstance"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = autoscaling.NewSchedule(ctx, "foobar", &autoscaling.ScheduleArgs{
/// 			ScheduledActionName:  pulumi.String("foobar"),
/// 			MinSize:              pulumi.Int(0),
/// 			MaxSize:              pulumi.Int(1),
/// 			DesiredCapacity:      pulumi.Int(0),
/// 			StartTime:            pulumi.String("2016-12-11T18:00:00Z"),
/// 			EndTime:              pulumi.String("2016-12-12T06:00:00Z"),
/// 			AutoscalingGroupName: foobar.Name,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_autoscaling_group" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   availability_zones        = ["us-west-2a"]
///   name                      = "test-foobar5"
///   max_size                  = 1
///   min_size                  = 1
///   health_check_grace_period = 300
///   health_check_type         = "ELB"
///   force_delete              = true
///   termination_policies      = ["OldestInstance"]
/// }
/// resource "aws_autoscaling_schedule" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   scheduled_action_name  = "foobar"
///   min_size               = 0
///   max_size               = 1
///   desired_capacity       = 0
///   start_time             = "2016-12-11T18:00:00Z"
///   end_time               = "2016-12-12T06:00:00Z"
///   autoscaling_group_name = aws_autoscaling_group.foobar.name
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.autoscaling.Group;
/// import com.pulumi.aws.autoscaling.GroupArgs;
/// import com.pulumi.aws.autoscaling.Schedule;
/// import com.pulumi.aws.autoscaling.ScheduleArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var foobar = new Group("foobar", GroupArgs.builder()
///             .availabilityZones("us-west-2a")
///             .name("test-foobar5")
///             .maxSize(1)
///             .minSize(1)
///             .healthCheckGracePeriod(300)
///             .healthCheckType("ELB")
///             .forceDelete(true)
///             .terminationPolicies("OldestInstance")
///             .build());
///
///         var foobarSchedule = new Schedule("foobarSchedule", ScheduleArgs.builder()
///             .scheduledActionName("foobar")
///             .minSize(0)
///             .maxSize(1)
///             .desiredCapacity(0)
///             .startTime("2016-12-11T18:00:00Z")
///             .endTime("2016-12-12T06:00:00Z")
///             .autoscalingGroupName(foobar.name())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   foobar:
///     type: aws:autoscaling:Group
///     properties:
///       availabilityZones:
///         - us-west-2a
///       name: test-foobar5
///       maxSize: 1
///       minSize: 1
///       healthCheckGracePeriod: 300
///       healthCheckType: ELB
///       forceDelete: true
///       terminationPolicies:
///         - OldestInstance
///   foobarSchedule:
///     type: aws:autoscaling:Schedule
///     name: foobar
///     properties:
///       scheduledActionName: foobar
///       minSize: 0
///       maxSize: 1
///       desiredCapacity: 0
///       startTime: 2016-12-11T18:00:00Z
///       endTime: 2016-12-12T06:00:00Z
///       autoscalingGroupName: ${foobar.name}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `autoscalingGroupName` (String) Name of the Auto Scaling group.
/// * `scheduledActionName` (String) Name of the scaling action.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import AutoScaling Schedules using `autoscalingGroupName` and `scheduledActionName` separated by a forward slash (`/`). For example:
///
/// ```sh
/// $ pulumi import aws:autoscaling/schedule:Schedule example example-asg/example-action
/// ```
class Schedule extends pulumi.CustomResource {
  /// ARN assigned by AWS to the Auto Scaling schedule.
  late final pulumi.Output<String> arn;

  /// The name of the Auto Scaling group.
  late final pulumi.Output<String> autoscalingGroupName;

  /// The initial capacity of the Auto Scaling group after the scheduled action runs and the capacity it attempts to maintain. Set to `-1` if you don't want to change the desired capacity at the scheduled time. Defaults to `0`.
  late final pulumi.Output<int> desiredCapacity;

  /// The date and time for the recurring schedule to end, in UTC with the format `"YYYY-MM-DDThh:mm:ssZ"` (e.g. `"2021-06-01T00:00:00Z"`).
  late final pulumi.Output<String> endTime;

  /// The maximum size of the Auto Scaling group. Set to `-1` if you don't want to change the maximum size at the scheduled time. Defaults to `0`.
  late final pulumi.Output<int> maxSize;

  /// The minimum size of the Auto Scaling group. Set to `-1` if you don't want to change the minimum size at the scheduled time. Defaults to `0`.
  late final pulumi.Output<int> minSize;

  /// The recurring schedule for this action specified using the Unix cron syntax format.
  late final pulumi.Output<String> recurrence;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// The name of this scaling action.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> scheduledActionName;

  /// The date and time for the recurring schedule to start, in UTC with the format `"YYYY-MM-DDThh:mm:ssZ"` (e.g. `"2021-06-01T00:00:00Z"`).
  late final pulumi.Output<String> startTime;

  /// Specifies the time zone for a cron expression. Valid values are the canonical names of the IANA time zones (such as `Etc/GMT+9` or `Pacific/Tahiti`).
  ///
  /// &gt; **NOTE:** When `startTime` and `endTime` are specified with `recurrence` , they form the boundaries of when the recurring action will start and stop.
  late final pulumi.Output<String> timeZone;

  /// Creates a new [Schedule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Schedule]. {@macro pulumi_autoscaling_schedule_schedule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Schedule(
    String name, {
    ScheduleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:autoscaling/schedule:Schedule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    autoscalingGroupName = registerOutput<String>('autoscalingGroupName');
    desiredCapacity = registerOutput<int>('desiredCapacity');
    endTime = registerOutput<String>('endTime');
    maxSize = registerOutput<int>('maxSize');
    minSize = registerOutput<int>('minSize');
    recurrence = registerOutput<String>('recurrence');
    region = registerOutput<String>('region');
    scheduledActionName = registerOutput<String>('scheduledActionName');
    startTime = registerOutput<String>('startTime');
    timeZone = registerOutput<String>('timeZone');
  }

  /// Gets an existing [Schedule] resource's state with the given [name] and [id].
  static Schedule get(
    String name,
    pulumi.Input<String> id, {
    ScheduleState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Schedule._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Schedule._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:autoscaling/schedule:Schedule',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    autoscalingGroupName = registerOutput<String>('autoscalingGroupName');
    desiredCapacity = registerOutput<int>('desiredCapacity');
    endTime = registerOutput<String>('endTime');
    maxSize = registerOutput<int>('maxSize');
    minSize = registerOutput<int>('minSize');
    recurrence = registerOutput<String>('recurrence');
    region = registerOutput<String>('region');
    scheduledActionName = registerOutput<String>('scheduledActionName');
    startTime = registerOutput<String>('startTime');
    timeZone = registerOutput<String>('timeZone');
  }

  /// Creates a typed reference to an existing [Schedule] resource.
  Schedule.reference(String urn)
    : super(
        'aws:autoscaling/schedule:Schedule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    autoscalingGroupName = registerOutput<String>('autoscalingGroupName');
    desiredCapacity = registerOutput<int>('desiredCapacity');
    endTime = registerOutput<String>('endTime');
    maxSize = registerOutput<int>('maxSize');
    minSize = registerOutput<int>('minSize');
    recurrence = registerOutput<String>('recurrence');
    region = registerOutput<String>('region');
    scheduledActionName = registerOutput<String>('scheduledActionName');
    startTime = registerOutput<String>('startTime');
    timeZone = registerOutput<String>('timeZone');
  }
}
