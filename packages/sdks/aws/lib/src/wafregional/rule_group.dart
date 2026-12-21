import 'package:pulumi/pulumi.dart' as pulumi;
import 'rule_group_activated_rule.dart';
import 'rule_group_args.dart';
import 'rule_group_state.dart';

/// Provides a WAF Regional Rule Group Resource
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.wafregional.Rule("example", {
///     name: "example",
///     metricName: "example",
/// });
/// const exampleRuleGroup = new aws.wafregional.RuleGroup("example", {
///     activatedRules: [{
///         action: {
///             type: "COUNT",
///         },
///         priority: 50,
///         ruleId: example.id,
///     }],
///     name: "example",
///     metricName: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.wafregional.Rule("example",
///     name="example",
///     metric_name="example")
/// example_rule_group = aws.wafregional.RuleGroup("example",
///     activated_rules=[{
///         "action": {
///             "type": "COUNT",
///         },
///         "priority": 50,
///         "rule_id": example.id,
///     }],
///     name="example",
///     metric_name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.WafRegional.Rule("example", new()
///     {
///         Name = "example",
///         MetricName = "example",
///     });
///
///     var exampleRuleGroup = new Aws.WafRegional.RuleGroup("example", new()
///     {
///         ActivatedRules = new[]
///         {
///             new Aws.WafRegional.Inputs.RuleGroupActivatedRuleArgs
///             {
///                 Action = new Aws.WafRegional.Inputs.RuleGroupActivatedRuleActionArgs
///                 {
///                     Type = "COUNT",
///                 },
///                 Priority = 50,
///                 RuleId = example.Id,
///             },
///         },
///         Name = "example",
///         MetricName = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/wafregional"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := wafregional.NewRule(ctx, "example", &wafregional.RuleArgs{
/// 			Name:       pulumi.String("example"),
/// 			MetricName: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = wafregional.NewRuleGroup(ctx, "example", &wafregional.RuleGroupArgs{
/// 			ActivatedRules: wafregional.RuleGroupActivatedRuleArray{
/// 				&wafregional.RuleGroupActivatedRuleArgs{
/// 					Action: &wafregional.RuleGroupActivatedRuleActionArgs{
/// 						Type: pulumi.String("COUNT"),
/// 					},
/// 					Priority: pulumi.Int(50),
/// 					RuleId:   example.ID(),
/// 				},
/// 			},
/// 			Name:       pulumi.String("example"),
/// 			MetricName: pulumi.String("example"),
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
/// resource "aws_wafregional_rule" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "example"
///   metric_name = "example"
/// }
/// resource "aws_wafregional_rule_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   activated_rule {
///     action {
///       type = "COUNT"
///     }
///     priority = 50
///     rule_id  = aws_wafregional_rule.example.id
///   }
///   name        = "example"
///   metric_name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.wafregional.Rule;
/// import com.pulumi.aws.wafregional.RuleArgs;
/// import com.pulumi.aws.wafregional.RuleGroup;
/// import com.pulumi.aws.wafregional.RuleGroupArgs;
/// import com.pulumi.aws.wafregional.inputs.RuleGroupActivatedRuleArgs;
/// import com.pulumi.aws.wafregional.inputs.RuleGroupActivatedRuleActionArgs;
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
///         var example = new Rule("example", RuleArgs.builder()
///             .name("example")
///             .metricName("example")
///             .build());
///
///         var exampleRuleGroup = new RuleGroup("exampleRuleGroup", RuleGroupArgs.builder()
///             .activatedRules(RuleGroupActivatedRuleArgs.builder()
///                 .action(RuleGroupActivatedRuleActionArgs.builder()
///                     .type("COUNT")
///                     .build())
///                 .priority(50)
///                 .ruleId(example.id())
///                 .build())
///             .name("example")
///             .metricName("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:wafregional:Rule
///     properties:
///       name: example
///       metricName: example
///   exampleRuleGroup:
///     type: aws:wafregional:RuleGroup
///     name: example
///     properties:
///       activatedRules:
///         - action:
///             type: COUNT
///           priority: 50
///           ruleId: ${example.id}
///       name: example
///       metricName: example
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import WAF Regional Rule Group using the ID. For example:
///
/// ```sh
/// $ pulumi import aws:wafregional/ruleGroup:RuleGroup example a1b2c3d4-d5f6-7777-8888-9999aaaabbbbcccc
/// ```
class RuleGroup extends pulumi.CustomResource {
  /// List of activated rules. See `activatedRule` Block below for details.
  late final pulumi.Output<List<RuleGroupActivatedRule>?> activatedRules;
  /// ARN of the WAF Regional Rule Group.
  late final pulumi.Output<String> arn;
  /// Friendly name for the metrics from the rule group.
  late final pulumi.Output<String> metricName;
  /// Friendly name of the rule group.
  late final pulumi.Output<String> name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [RuleGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RuleGroup]. {@macro pulumi_wafregional_rule_group_rule_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RuleGroup(
    String name, {
    RuleGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:wafregional/ruleGroup:RuleGroup',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    activatedRules = registerOutput<List<RuleGroupActivatedRule>?>('activatedRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RuleGroupActivatedRule>(guardedValue, (value) => RuleGroupActivatedRule.fromMap((value as Map).cast<String, dynamic>())); });
    arn = registerOutput<String>('arn');
    metricName = registerOutput<String>('metricName');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Gets an existing [RuleGroup] resource's state with the given [name] and [id].
  static RuleGroup get(
    String name,
    pulumi.Input<String> id, {
    RuleGroupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RuleGroup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RuleGroup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:wafregional/ruleGroup:RuleGroup',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    activatedRules = registerOutput<List<RuleGroupActivatedRule>?>('activatedRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RuleGroupActivatedRule>(guardedValue, (value) => RuleGroupActivatedRule.fromMap((value as Map).cast<String, dynamic>())); });
    arn = registerOutput<String>('arn');
    metricName = registerOutput<String>('metricName');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Creates a typed reference to an existing [RuleGroup] resource.
  RuleGroup.reference(String urn)
    : super(
        'aws:wafregional/ruleGroup:RuleGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    activatedRules = registerOutput<List<RuleGroupActivatedRule>?>('activatedRules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RuleGroupActivatedRule>(guardedValue, (value) => RuleGroupActivatedRule.fromMap((value as Map).cast<String, dynamic>())); });
    arn = registerOutput<String>('arn');
    metricName = registerOutput<String>('metricName');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }
}
