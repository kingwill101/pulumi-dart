import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_testing_plan_args.dart';
import 'restore_testing_plan_recovery_point_selection.dart';
import 'restore_testing_plan_state.dart';

/// Resource for managing an AWS Backup Restore Testing Plan.
///
/// ## Example Usage
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.backup.RestoreTestingPlan("example", {
///     recoveryPointSelection: {
///         algorithm: "LATEST_WITHIN_WINDOW",
///         includeVaults: ["*"],
///         recoveryPointTypes: ["CONTINUOUS"],
///     },
///     name: "example_restore_testing_plan",
///     scheduleExpression: "cron(0 12 ? * * *)",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.backup.RestoreTestingPlan("example",
///     recovery_point_selection={
///         "algorithm": "LATEST_WITHIN_WINDOW",
///         "include_vaults": ["*"],
///         "recovery_point_types": ["CONTINUOUS"],
///     },
///     name="example_restore_testing_plan",
///     schedule_expression="cron(0 12 ? * * *)")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Backup.RestoreTestingPlan("example", new()
///     {
///         RecoveryPointSelection = new Aws.Backup.Inputs.RestoreTestingPlanRecoveryPointSelectionArgs
///         {
///             Algorithm = "LATEST_WITHIN_WINDOW",
///             IncludeVaults = new[]
///             {
///                 "*",
///             },
///             RecoveryPointTypes = new[]
///             {
///                 "CONTINUOUS",
///             },
///         },
///         Name = "example_restore_testing_plan",
///         ScheduleExpression = "cron(0 12 ? * * *)",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/backup"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := backup.NewRestoreTestingPlan(ctx, "example", &backup.RestoreTestingPlanArgs{
/// 			RecoveryPointSelection: &backup.RestoreTestingPlanRecoveryPointSelectionArgs{
/// 				Algorithm: pulumi.String("LATEST_WITHIN_WINDOW"),
/// 				IncludeVaults: pulumi.StringArray{
/// 					pulumi.String("*"),
/// 				},
/// 				RecoveryPointTypes: pulumi.StringArray{
/// 					pulumi.String("CONTINUOUS"),
/// 				},
/// 			},
/// 			Name:               pulumi.String("example_restore_testing_plan"),
/// 			ScheduleExpression: pulumi.String("cron(0 12 ? * * *)"),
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
/// resource "aws_backup_restore_testing_plan" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   recovery_point_selection {
///     algorithm            = "LATEST_WITHIN_WINDOW"
///     include_vaults       = ["*"]
///     recovery_point_types = ["CONTINUOUS"]
///   }
///   name                = "example_restore_testing_plan"
///   schedule_expression = "cron(0 12 ? * * *)"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.backup.RestoreTestingPlan;
/// import com.pulumi.aws.backup.RestoreTestingPlanArgs;
/// import com.pulumi.aws.backup.inputs.RestoreTestingPlanRecoveryPointSelectionArgs;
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
///         var example = new RestoreTestingPlan("example", RestoreTestingPlanArgs.builder()
///             .recoveryPointSelection(RestoreTestingPlanRecoveryPointSelectionArgs.builder()
///                 .algorithm("LATEST_WITHIN_WINDOW")
///                 .includeVaults("*")
///                 .recoveryPointTypes("CONTINUOUS")
///                 .build())
///             .name("example_restore_testing_plan")
///             .scheduleExpression("cron(0 12 ? * * *)")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:backup:RestoreTestingPlan
///     properties:
///       recoveryPointSelection:
///         algorithm: LATEST_WITHIN_WINDOW
///         includeVaults:
///           - '*'
///         recoveryPointTypes:
///           - CONTINUOUS
///       name: example_restore_testing_plan
///       scheduleExpression: cron(0 12 ? * * *)
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Backup Restore Testing Plan using the `name`. For example:
///
/// ```sh
/// $ pulumi import aws:backup/restoreTestingPlan:RestoreTestingPlan example my_testing_plan
/// ```
class RestoreTestingPlan extends pulumi.CustomResource {
  /// ARN of the Restore Testing Plan.
  late final pulumi.Output<String> arn;

  /// Name of the restore testing plan. Must be between 1 and 50 characters long and contain only alphanumeric characters and underscores.
  late final pulumi.Output<String> name;

  /// Recovery point selection configuration. See `recoveryPointSelection` below.
  late final pulumi.Output<RestoreTestingPlanRecoveryPointSelection>
  recoveryPointSelection;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Schedule expression for the restore testing plan.
  late final pulumi.Output<String> scheduleExpression;

  /// Timezone for the schedule expression. If not provided, the state value will be used.
  late final pulumi.Output<String> scheduleExpressionTimezone;

  /// Number of hours in the start window for the restore testing plan. Must be between 1 and 168.
  late final pulumi.Output<int> startWindowHours;

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [RestoreTestingPlan].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RestoreTestingPlan]. {@macro pulumi_backup_restore_testing_plan_restore_testing_plan_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RestoreTestingPlan(
    String name, {
    RestoreTestingPlanArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:backup/restoreTestingPlan:RestoreTestingPlan',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    recoveryPointSelection =
        registerOutput<RestoreTestingPlanRecoveryPointSelection>(
          'recoveryPointSelection',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RestoreTestingPlanRecoveryPointSelection.fromMap,
          ),
        );
    region = registerOutput<String>('region');
    scheduleExpression = registerOutput<String>('scheduleExpression');
    scheduleExpressionTimezone = registerOutput<String>(
      'scheduleExpressionTimezone',
    );
    startWindowHours = registerOutput<int>('startWindowHours');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [RestoreTestingPlan] resource's state with the given [name] and [id].
  static RestoreTestingPlan get(
    String name,
    pulumi.Input<String> id, {
    RestoreTestingPlanState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RestoreTestingPlan._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RestoreTestingPlan._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:backup/restoreTestingPlan:RestoreTestingPlan',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    recoveryPointSelection =
        registerOutput<RestoreTestingPlanRecoveryPointSelection>(
          'recoveryPointSelection',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RestoreTestingPlanRecoveryPointSelection.fromMap,
          ),
        );
    region = registerOutput<String>('region');
    scheduleExpression = registerOutput<String>('scheduleExpression');
    scheduleExpressionTimezone = registerOutput<String>(
      'scheduleExpressionTimezone',
    );
    startWindowHours = registerOutput<int>('startWindowHours');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [RestoreTestingPlan] resource.
  RestoreTestingPlan.reference(String urn)
    : super(
        'aws:backup/restoreTestingPlan:RestoreTestingPlan',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    name = registerOutput<String>('name');
    recoveryPointSelection =
        registerOutput<RestoreTestingPlanRecoveryPointSelection>(
          'recoveryPointSelection',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RestoreTestingPlanRecoveryPointSelection.fromMap,
          ),
        );
    region = registerOutput<String>('region');
    scheduleExpression = registerOutput<String>('scheduleExpression');
    scheduleExpressionTimezone = registerOutput<String>(
      'scheduleExpressionTimezone',
    );
    startWindowHours = registerOutput<int>('startWindowHours');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
