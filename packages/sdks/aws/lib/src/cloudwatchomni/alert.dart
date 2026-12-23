import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_args.dart';
import 'alert_notification_rule.dart';
import 'alert_rule.dart';
import 'alert_state.dart';

/// Manages an Amazon CloudWatch Omni alert.
///
/// An alert periodically evaluates a telemetry query in a space and sends notifications when its state changes.
///
/// ## Example Usage
///
/// ### Basic Usage
///
/// An alert's access profile must have an access grant that lets alerts assume it.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.cloudwatchomni.AccessGrant("example", {
///     principal: {
///         principalType: "ALERT",
///         principalId: "ALL",
///     },
///     scopedActions: [{
///         resources: [{
///             resourceType: "AccessProfile",
///             resourceArns: [exampleAwsCloudwatchomniAccessProfile.arn],
///         }],
///         actions: ["cloudwatch:AssumeAccessProfile"],
///     }],
///     name: "alerts-assume-example",
///     domainId: exampleAwsCloudwatchomniDomain.domainId,
///     spaceId: exampleAwsCloudwatchomniSpace.spaceId,
///     permission: "CUSTOM",
/// });
/// const exampleAlert = new aws.cloudwatchomni.Alert("example", {
///     rule: {
///         telemetryRule: {
///             query: {
///                 expression: "up",
///                 language: "PROMQL",
///             },
///             condition: {
///                 comparator: "GT",
///                 thresholdMode: "COUNT_OF_RESULTS",
///                 criticalThreshold: 0,
///             },
///             evaluation: {
///                 intervalSeconds: 60,
///             },
///             noData: {
///                 treatAs: "OK",
///             },
///         },
///     },
///     spaceId: exampleAwsCloudwatchomniSpace.spaceId,
///     profileId: exampleAwsCloudwatchomniAccessProfile.profileId,
///     name: "example",
/// }, {
///     dependsOn: [example],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.cloudwatchomni.AccessGrant("example",
///     principal={
///         "principal_type": "ALERT",
///         "principal_id": "ALL",
///     },
///     scoped_actions=[{
///         "resources": [{
///             "resource_type": "AccessProfile",
///             "resource_arns": [example_aws_cloudwatchomni_access_profile["arn"]],
///         }],
///         "actions": ["cloudwatch:AssumeAccessProfile"],
///     }],
///     name="alerts-assume-example",
///     domain_id=example_aws_cloudwatchomni_domain["domainId"],
///     space_id=example_aws_cloudwatchomni_space["spaceId"],
///     permission="CUSTOM")
/// example_alert = aws.cloudwatchomni.Alert("example",
///     rule={
///         "telemetry_rule": {
///             "query": {
///                 "expression": "up",
///                 "language": "PROMQL",
///             },
///             "condition": {
///                 "comparator": "GT",
///                 "threshold_mode": "COUNT_OF_RESULTS",
///                 "critical_threshold": float(0),
///             },
///             "evaluation": {
///                 "interval_seconds": 60,
///             },
///             "no_data": {
///                 "treat_as": "OK",
///             },
///         },
///     },
///     space_id=example_aws_cloudwatchomni_space["spaceId"],
///     profile_id=example_aws_cloudwatchomni_access_profile["profileId"],
///     name="example",
///     opts = pulumi.ResourceOptions(depends_on=[example]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.CloudWatchOmni.AccessGrant("example", new()
///     {
///         Principal = new Aws.CloudWatchOmni.Inputs.AccessGrantPrincipalArgs
///         {
///             PrincipalType = "ALERT",
///             PrincipalId = "ALL",
///         },
///         ScopedActions = new[]
///         {
///             new Aws.CloudWatchOmni.Inputs.AccessGrantScopedActionArgs
///             {
///                 Resources = new[]
///                 {
///                     new Aws.CloudWatchOmni.Inputs.AccessGrantScopedActionResourceArgs
///                     {
///                         ResourceType = "AccessProfile",
///                         ResourceArns = new[]
///                         {
///                             exampleAwsCloudwatchomniAccessProfile.Arn,
///                         },
///                     },
///                 },
///                 Actions = new[]
///                 {
///                     "cloudwatch:AssumeAccessProfile",
///                 },
///             },
///         },
///         Name = "alerts-assume-example",
///         DomainId = exampleAwsCloudwatchomniDomain.DomainId,
///         SpaceId = exampleAwsCloudwatchomniSpace.SpaceId,
///         Permission = "CUSTOM",
///     });
///
///     var exampleAlert = new Aws.CloudWatchOmni.Alert("example", new()
///     {
///         Rule = new Aws.CloudWatchOmni.Inputs.AlertRuleArgs
///         {
///             TelemetryRule = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleArgs
///             {
///                 Query = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleQueryArgs
///                 {
///                     Expression = "up",
///                     Language = "PROMQL",
///                 },
///                 Condition = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleConditionArgs
///                 {
///                     Comparator = "GT",
///                     ThresholdMode = "COUNT_OF_RESULTS",
///                     CriticalThreshold = 0.0,
///                 },
///                 Evaluation = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleEvaluationArgs
///                 {
///                     IntervalSeconds = 60,
///                 },
///                 NoData = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleNoDataArgs
///                 {
///                     TreatAs = "OK",
///                 },
///             },
///         },
///         SpaceId = exampleAwsCloudwatchomniSpace.SpaceId,
///         ProfileId = exampleAwsCloudwatchomniAccessProfile.ProfileId,
///         Name = "example",
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             example,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cloudwatchomni"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := cloudwatchomni.NewAccessGrant(ctx, "example", &cloudwatchomni.AccessGrantArgs{
/// 			Principal: &cloudwatchomni.AccessGrantPrincipalArgs{
/// 				PrincipalType: pulumi.String("ALERT"),
/// 				PrincipalId:   pulumi.String("ALL"),
/// 			},
/// 			ScopedActions: cloudwatchomni.AccessGrantScopedActionArray{
/// 				&cloudwatchomni.AccessGrantScopedActionArgs{
/// 					Resources: cloudwatchomni.AccessGrantScopedActionResourceArray{
/// 						&cloudwatchomni.AccessGrantScopedActionResourceArgs{
/// 							ResourceType: pulumi.String("AccessProfile"),
/// 							ResourceArns: pulumi.StringArray{
/// 								exampleAwsCloudwatchomniAccessProfile.Arn,
/// 							},
/// 						},
/// 					},
/// 					Actions: pulumi.StringArray{
/// 						pulumi.String("cloudwatch:AssumeAccessProfile"),
/// 					},
/// 				},
/// 			},
/// 			Name:       pulumi.String("alerts-assume-example"),
/// 			DomainId:   pulumi.Any(exampleAwsCloudwatchomniDomain.DomainId),
/// 			SpaceId:    pulumi.Any(exampleAwsCloudwatchomniSpace.SpaceId),
/// 			Permission: pulumi.String("CUSTOM"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = cloudwatchomni.NewAlert(ctx, "example", &cloudwatchomni.AlertArgs{
/// 			Rule: &cloudwatchomni.AlertRuleArgs{
/// 				TelemetryRule: &cloudwatchomni.AlertRuleTelemetryRuleArgs{
/// 					Query: &cloudwatchomni.AlertRuleTelemetryRuleQueryArgs{
/// 						Expression: pulumi.String("up"),
/// 						Language:   pulumi.String("PROMQL"),
/// 					},
/// 					Condition: &cloudwatchomni.AlertRuleTelemetryRuleConditionArgs{
/// 						Comparator:        pulumi.String("GT"),
/// 						ThresholdMode:     pulumi.String("COUNT_OF_RESULTS"),
/// 						CriticalThreshold: pulumi.Float64(0),
/// 					},
/// 					Evaluation: &cloudwatchomni.AlertRuleTelemetryRuleEvaluationArgs{
/// 						IntervalSeconds: pulumi.Int(60),
/// 					},
/// 					NoData: &cloudwatchomni.AlertRuleTelemetryRuleNoDataArgs{
/// 						TreatAs: pulumi.String("OK"),
/// 					},
/// 				},
/// 			},
/// 			SpaceId:   pulumi.Any(exampleAwsCloudwatchomniSpace.SpaceId),
/// 			ProfileId: pulumi.Any(exampleAwsCloudwatchomniAccessProfile.ProfileId),
/// 			Name:      pulumi.String("example"),
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			example,
/// 		}))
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
/// resource "aws_cloudwatchomni_access_grant" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   principal {
///     principal_type = "ALERT"
///     principal_id   = "ALL"
///   }
///   scoped_action {
///     resource {
///       resource_type = "AccessProfile"
///       resource_arns = [exampleAwsCloudwatchomniAccessProfile.arn]
///     }
///     actions = ["cloudwatch:AssumeAccessProfile"]
///   }
///   name       = "alerts-assume-example"
///   domain_id  = exampleAwsCloudwatchomniDomain.domainId
///   space_id   = exampleAwsCloudwatchomniSpace.spaceId
///   permission = "CUSTOM"
/// }
/// resource "aws_cloudwatchomni_alert" "example" {
///   depends_on = [aws_cloudwatchomni_access_grant.example]
///   lifecycle {
///     create_before_destroy = true
///   }
///   rule {
///     telemetry_rule {
///       query {
///         expression = "up"
///         language   = "PROMQL"
///       }
///       condition {
///         comparator         = "GT"
///         threshold_mode     = "COUNT_OF_RESULTS"
///         critical_threshold = 0
///       }
///       evaluation {
///         interval_seconds = 60
///       }
///       no_data {
///         treat_as = "OK"
///       }
///     }
///   }
///   space_id   = exampleAwsCloudwatchomniSpace.spaceId
///   profile_id = exampleAwsCloudwatchomniAccessProfile.profileId
///   name       = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cloudwatchomni.AccessGrant;
/// import com.pulumi.aws.cloudwatchomni.AccessGrantArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AccessGrantPrincipalArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AccessGrantScopedActionArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AccessGrantScopedActionResourceArgs;
/// import com.pulumi.aws.cloudwatchomni.Alert;
/// import com.pulumi.aws.cloudwatchomni.AlertArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleQueryArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleConditionArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleEvaluationArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleNoDataArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         var example = new AccessGrant("example", AccessGrantArgs.builder()
///             .principal(AccessGrantPrincipalArgs.builder()
///                 .principalType("ALERT")
///                 .principalId("ALL")
///                 .build())
///             .scopedActions(AccessGrantScopedActionArgs.builder()
///                 .resources(AccessGrantScopedActionResourceArgs.builder()
///                     .resourceType("AccessProfile")
///                     .resourceArns(exampleAwsCloudwatchomniAccessProfile.get("arn"))
///                     .build())
///                 .actions("cloudwatch:AssumeAccessProfile")
///                 .build())
///             .name("alerts-assume-example")
///             .domainId(exampleAwsCloudwatchomniDomain.get("domainId"))
///             .spaceId(exampleAwsCloudwatchomniSpace.get("spaceId"))
///             .permission("CUSTOM")
///             .build());
///
///         var exampleAlert = new Alert("exampleAlert", AlertArgs.builder()
///             .rule(AlertRuleArgs.builder()
///                 .telemetryRule(AlertRuleTelemetryRuleArgs.builder()
///                     .query(AlertRuleTelemetryRuleQueryArgs.builder()
///                         .expression("up")
///                         .language("PROMQL")
///                         .build())
///                     .condition(AlertRuleTelemetryRuleConditionArgs.builder()
///                         .comparator("GT")
///                         .thresholdMode("COUNT_OF_RESULTS")
///                         .criticalThreshold(0.0)
///                         .build())
///                     .evaluation(AlertRuleTelemetryRuleEvaluationArgs.builder()
///                         .intervalSeconds(60)
///                         .build())
///                     .noData(AlertRuleTelemetryRuleNoDataArgs.builder()
///                         .treatAs("OK")
///                         .build())
///                     .build())
///                 .build())
///             .spaceId(exampleAwsCloudwatchomniSpace.get("spaceId"))
///             .profileId(exampleAwsCloudwatchomniAccessProfile.get("profileId"))
///             .name("example")
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(example)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:cloudwatchomni:AccessGrant
///     properties:
///       principal:
///         principalType: ALERT
///         principalId: ALL
///       scopedActions:
///         - resources:
///             - resourceType: AccessProfile
///               resourceArns:
///                 - ${exampleAwsCloudwatchomniAccessProfile.arn}
///           actions:
///             - cloudwatch:AssumeAccessProfile
///       name: alerts-assume-example
///       domainId: ${exampleAwsCloudwatchomniDomain.domainId}
///       spaceId: ${exampleAwsCloudwatchomniSpace.spaceId}
///       permission: CUSTOM
///   exampleAlert:
///     type: aws:cloudwatchomni:Alert
///     name: example
///     properties:
///       rule:
///         telemetryRule:
///           query:
///             expression: up
///             language: PROMQL
///           condition:
///             comparator: GT
///             thresholdMode: COUNT_OF_RESULTS
///             criticalThreshold: 0
///           evaluation:
///             intervalSeconds: 60
///           noData:
///             treatAs: OK
///       spaceId: ${exampleAwsCloudwatchomniSpace.spaceId}
///       profileId: ${exampleAwsCloudwatchomniAccessProfile.profileId}
///       name: example
///     options:
///       dependsOn:
///         - ${example}
/// ```
///
///
/// ### With Notifications
///
/// The SNS topic's access policy must allow the `cloudwatch.amazonaws.com` service principal to publish to it. The access grant is the same as in the basic example.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.cloudwatchomni.Alert("example", {
///     rule: {
///         telemetryRule: {
///             query: {
///                 expression: "up == 0",
///                 language: "PROMQL",
///             },
///             condition: {
///                 comparator: "GT",
///                 thresholdMode: "COUNT_OF_RESULTS",
///                 criticalThreshold: 0,
///             },
///             evaluation: {
///                 intervalSeconds: 60,
///                 pendingDurationSeconds: 120,
///                 recoveryDurationSeconds: 300,
///             },
///             noData: {
///                 treatAs: "OK",
///             },
///         },
///     },
///     notificationRules: [{
///         target: {
///             arn: exampleAwsSnsTopic.arn,
///             type: "sns",
///         },
///         trigger: {
///             stateValues: [
///                 "CRITICAL",
///                 "OK",
///             ],
///         },
///     }],
///     spaceId: exampleAwsCloudwatchomniSpace.spaceId,
///     profileId: exampleAwsCloudwatchomniAccessProfile.profileId,
///     name: "example",
///     description: "Fires when any target is down.",
/// }, {
///     dependsOn: [exampleAwsCloudwatchomniAccessGrant],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.cloudwatchomni.Alert("example",
///     rule={
///         "telemetry_rule": {
///             "query": {
///                 "expression": "up == 0",
///                 "language": "PROMQL",
///             },
///             "condition": {
///                 "comparator": "GT",
///                 "threshold_mode": "COUNT_OF_RESULTS",
///                 "critical_threshold": float(0),
///             },
///             "evaluation": {
///                 "interval_seconds": 60,
///                 "pending_duration_seconds": 120,
///                 "recovery_duration_seconds": 300,
///             },
///             "no_data": {
///                 "treat_as": "OK",
///             },
///         },
///     },
///     notification_rules=[{
///         "target": {
///             "arn": example_aws_sns_topic["arn"],
///             "type": "sns",
///         },
///         "trigger": {
///             "state_values": [
///                 "CRITICAL",
///                 "OK",
///             ],
///         },
///     }],
///     space_id=example_aws_cloudwatchomni_space["spaceId"],
///     profile_id=example_aws_cloudwatchomni_access_profile["profileId"],
///     name="example",
///     description="Fires when any target is down.",
///     opts = pulumi.ResourceOptions(depends_on=[example_aws_cloudwatchomni_access_grant]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.CloudWatchOmni.Alert("example", new()
///     {
///         Rule = new Aws.CloudWatchOmni.Inputs.AlertRuleArgs
///         {
///             TelemetryRule = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleArgs
///             {
///                 Query = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleQueryArgs
///                 {
///                     Expression = "up == 0",
///                     Language = "PROMQL",
///                 },
///                 Condition = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleConditionArgs
///                 {
///                     Comparator = "GT",
///                     ThresholdMode = "COUNT_OF_RESULTS",
///                     CriticalThreshold = 0.0,
///                 },
///                 Evaluation = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleEvaluationArgs
///                 {
///                     IntervalSeconds = 60,
///                     PendingDurationSeconds = 120,
///                     RecoveryDurationSeconds = 300,
///                 },
///                 NoData = new Aws.CloudWatchOmni.Inputs.AlertRuleTelemetryRuleNoDataArgs
///                 {
///                     TreatAs = "OK",
///                 },
///             },
///         },
///         NotificationRules = new[]
///         {
///             new Aws.CloudWatchOmni.Inputs.AlertNotificationRuleArgs
///             {
///                 Target = new Aws.CloudWatchOmni.Inputs.AlertNotificationRuleTargetArgs
///                 {
///                     Arn = exampleAwsSnsTopic.Arn,
///                     Type = "sns",
///                 },
///                 Trigger = new Aws.CloudWatchOmni.Inputs.AlertNotificationRuleTriggerArgs
///                 {
///                     StateValues = new[]
///                     {
///                         "CRITICAL",
///                         "OK",
///                     },
///                 },
///             },
///         },
///         SpaceId = exampleAwsCloudwatchomniSpace.SpaceId,
///         ProfileId = exampleAwsCloudwatchomniAccessProfile.ProfileId,
///         Name = "example",
///         Description = "Fires when any target is down.",
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             exampleAwsCloudwatchomniAccessGrant,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cloudwatchomni"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudwatchomni.NewAlert(ctx, "example", &cloudwatchomni.AlertArgs{
/// 			Rule: &cloudwatchomni.AlertRuleArgs{
/// 				TelemetryRule: &cloudwatchomni.AlertRuleTelemetryRuleArgs{
/// 					Query: &cloudwatchomni.AlertRuleTelemetryRuleQueryArgs{
/// 						Expression: pulumi.String("up == 0"),
/// 						Language:   pulumi.String("PROMQL"),
/// 					},
/// 					Condition: &cloudwatchomni.AlertRuleTelemetryRuleConditionArgs{
/// 						Comparator:        pulumi.String("GT"),
/// 						ThresholdMode:     pulumi.String("COUNT_OF_RESULTS"),
/// 						CriticalThreshold: pulumi.Float64(0),
/// 					},
/// 					Evaluation: &cloudwatchomni.AlertRuleTelemetryRuleEvaluationArgs{
/// 						IntervalSeconds:         pulumi.Int(60),
/// 						PendingDurationSeconds:  pulumi.Int(120),
/// 						RecoveryDurationSeconds: pulumi.Int(300),
/// 					},
/// 					NoData: &cloudwatchomni.AlertRuleTelemetryRuleNoDataArgs{
/// 						TreatAs: pulumi.String("OK"),
/// 					},
/// 				},
/// 			},
/// 			NotificationRules: cloudwatchomni.AlertNotificationRuleArray{
/// 				&cloudwatchomni.AlertNotificationRuleArgs{
/// 					Target: &cloudwatchomni.AlertNotificationRuleTargetArgs{
/// 						Arn:  pulumi.Any(exampleAwsSnsTopic.Arn),
/// 						Type: pulumi.String("sns"),
/// 					},
/// 					Trigger: &cloudwatchomni.AlertNotificationRuleTriggerArgs{
/// 						StateValues: pulumi.StringArray{
/// 							pulumi.String("CRITICAL"),
/// 							pulumi.String("OK"),
/// 						},
/// 					},
/// 				},
/// 			},
/// 			SpaceId:     pulumi.Any(exampleAwsCloudwatchomniSpace.SpaceId),
/// 			ProfileId:   pulumi.Any(exampleAwsCloudwatchomniAccessProfile.ProfileId),
/// 			Name:        pulumi.String("example"),
/// 			Description: pulumi.String("Fires when any target is down."),
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			exampleAwsCloudwatchomniAccessGrant,
/// 		}))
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
/// resource "aws_cloudwatchomni_alert" "example" {
///   depends_on = [exampleAwsCloudwatchomniAccessGrant]
///   lifecycle {
///     create_before_destroy = true
///   }
///   rule {
///     telemetry_rule {
///       query {
///         expression = "up == 0"
///         language   = "PROMQL"
///       }
///       condition {
///         comparator         = "GT"
///         threshold_mode     = "COUNT_OF_RESULTS"
///         critical_threshold = 0
///       }
///       evaluation {
///         interval_seconds          = 60
///         pending_duration_seconds  = 120
///         recovery_duration_seconds = 300
///       }
///       no_data {
///         treat_as = "OK"
///       }
///     }
///   }
///   notification_rule {
///     target {
///       arn  = exampleAwsSnsTopic.arn
///       type = "sns"
///     }
///     trigger {
///       state_values = ["CRITICAL", "OK"]
///     }
///   }
///   space_id    = exampleAwsCloudwatchomniSpace.spaceId
///   profile_id  = exampleAwsCloudwatchomniAccessProfile.profileId
///   name        = "example"
///   description = "Fires when any target is down."
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cloudwatchomni.Alert;
/// import com.pulumi.aws.cloudwatchomni.AlertArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleQueryArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleConditionArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleEvaluationArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertRuleTelemetryRuleNoDataArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertNotificationRuleArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertNotificationRuleTargetArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.AlertNotificationRuleTriggerArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         var example = new Alert("example", AlertArgs.builder()
///             .rule(AlertRuleArgs.builder()
///                 .telemetryRule(AlertRuleTelemetryRuleArgs.builder()
///                     .query(AlertRuleTelemetryRuleQueryArgs.builder()
///                         .expression("up == 0")
///                         .language("PROMQL")
///                         .build())
///                     .condition(AlertRuleTelemetryRuleConditionArgs.builder()
///                         .comparator("GT")
///                         .thresholdMode("COUNT_OF_RESULTS")
///                         .criticalThreshold(0.0)
///                         .build())
///                     .evaluation(AlertRuleTelemetryRuleEvaluationArgs.builder()
///                         .intervalSeconds(60)
///                         .pendingDurationSeconds(120)
///                         .recoveryDurationSeconds(300)
///                         .build())
///                     .noData(AlertRuleTelemetryRuleNoDataArgs.builder()
///                         .treatAs("OK")
///                         .build())
///                     .build())
///                 .build())
///             .notificationRules(AlertNotificationRuleArgs.builder()
///                 .target(AlertNotificationRuleTargetArgs.builder()
///                     .arn(exampleAwsSnsTopic.get("arn"))
///                     .type("sns")
///                     .build())
///                 .trigger(AlertNotificationRuleTriggerArgs.builder()
///                     .stateValues(
///                         "CRITICAL",
///                         "OK")
///                     .build())
///                 .build())
///             .spaceId(exampleAwsCloudwatchomniSpace.get("spaceId"))
///             .profileId(exampleAwsCloudwatchomniAccessProfile.get("profileId"))
///             .name("example")
///             .description("Fires when any target is down.")
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(exampleAwsCloudwatchomniAccessGrant)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:cloudwatchomni:Alert
///     properties:
///       rule:
///         telemetryRule:
///           query:
///             expression: up == 0
///             language: PROMQL
///           condition:
///             comparator: GT
///             thresholdMode: COUNT_OF_RESULTS
///             criticalThreshold: 0
///           evaluation:
///             intervalSeconds: 60
///             pendingDurationSeconds: 120
///             recoveryDurationSeconds: 300
///           noData:
///             treatAs: OK
///       notificationRules:
///         - target:
///             arn: ${exampleAwsSnsTopic.arn}
///             type: sns
///           trigger:
///             stateValues:
///               - CRITICAL
///               - OK
///       spaceId: ${exampleAwsCloudwatchomniSpace.spaceId}
///       profileId: ${exampleAwsCloudwatchomniAccessProfile.profileId}
///       name: example
///       description: Fires when any target is down.
///     options:
///       dependsOn:
///         - ${exampleAwsCloudwatchomniAccessGrant}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `alertId` (String) Alert ID.
/// * `spaceId` (String) Space ID.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import a CloudWatch Omni Alert using the `spaceId` and `alertId` separated by a comma (`,`). For example:
///
/// ```sh
/// $ pulumi import aws:cloudwatchomni/alert:Alert example 12345678-1234-1234-1234-123456789012,0123456789abcdef0123456789abcdef
/// ```
class Alert extends pulumi.CustomResource {
  /// Unique identifier of the alert.
  late final pulumi.Output<String> alertId;
  /// ARN of the alert.
  late final pulumi.Output<String> arn;
  /// Description of the alert. Removing the description replaces the alert, because the service does not support clearing it.
  late final pulumi.Output<String?> description;
  /// Name of the alert. Must be 1-256 characters. Names don't have to be unique within a space.
  late final pulumi.Output<String> name;
  /// One or more rules that determine when and where notifications are sent. See below.
  late final pulumi.Output<List<AlertNotificationRule>?> notificationRules;
  /// Whether notifications are enabled for the alert. Defaults to `true`.
  late final pulumi.Output<bool> notificationsEnabled;
  /// ID of the access profile the alert uses to evaluate its query and send notifications. The access profile must have an access grant that lets alerts assume it: principal type `ALERT` with the custom action `cloudwatch:AssumeAccessProfile` (see `aws.cloudwatchomni.AccessGrant`).
  late final pulumi.Output<String> profileId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Rule that defines how the alert is evaluated. See below.
  late final pulumi.Output<AlertRule> rule;
  /// ID of the space that contains the alert.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> spaceId;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [Alert].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Alert]. {@macro pulumi_cloudwatchomni_alert_alert_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Alert(
    String name, {
    AlertArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudwatchomni/alert:Alert',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    alertId = registerOutput<String>('alertId');
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    this.name = registerOutput<String>('name');
    notificationRules = registerOutput<List<AlertNotificationRule>?>('notificationRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<AlertNotificationRule>(guardedValue, (value) => AlertNotificationRule.fromMap((value as Map).cast<String, dynamic>())); });
    notificationsEnabled = registerOutput<bool>('notificationsEnabled');
    profileId = registerOutput<String>('profileId');
    region = registerOutput<String>('region');
    rule = registerOutput<AlertRule>('rule', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AlertRule.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    spaceId = registerOutput<String>('spaceId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Gets an existing [Alert] resource's state with the given [name] and [id].
  static Alert get(
    String name,
    pulumi.Input<String> id, {
    AlertState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Alert._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Alert._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudwatchomni/alert:Alert',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    alertId = registerOutput<String>('alertId');
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    this.name = registerOutput<String>('name');
    notificationRules = registerOutput<List<AlertNotificationRule>?>('notificationRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<AlertNotificationRule>(guardedValue, (value) => AlertNotificationRule.fromMap((value as Map).cast<String, dynamic>())); });
    notificationsEnabled = registerOutput<bool>('notificationsEnabled');
    profileId = registerOutput<String>('profileId');
    region = registerOutput<String>('region');
    rule = registerOutput<AlertRule>('rule', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AlertRule.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    spaceId = registerOutput<String>('spaceId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Creates a typed reference to an existing [Alert] resource.
  Alert.reference(String urn)
    : super(
        'aws:cloudwatchomni/alert:Alert',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    alertId = registerOutput<String>('alertId');
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    this.name = registerOutput<String>('name');
    notificationRules = registerOutput<List<AlertNotificationRule>?>('notificationRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<AlertNotificationRule>(guardedValue, (value) => AlertNotificationRule.fromMap((value as Map).cast<String, dynamic>())); });
    notificationsEnabled = registerOutput<bool>('notificationsEnabled');
    profileId = registerOutput<String>('profileId');
    region = registerOutput<String>('region');
    rule = registerOutput<AlertRule>('rule', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AlertRule.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    spaceId = registerOutput<String>('spaceId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }
}
