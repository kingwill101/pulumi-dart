import 'package:pulumi/pulumi.dart' as pulumi;
import 'firewall_policy_args.dart';
import 'firewall_policy_encryption_configuration.dart';
import 'firewall_policy_firewall_policy.dart';
import 'firewall_policy_state.dart';

/// Provides an AWS Network Firewall Firewall Policy Resource
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getRegion({});
/// const currentGetPartition = aws.getPartition({});
/// const currentGetCallerIdentity = aws.getCallerIdentity({});
/// const example = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         statelessRuleGroupReferences: [{
///             priority: 1,
///             resourceArn: exampleAwsNetworkfirewallRuleGroup.arn,
///         }],
///         statelessDefaultActions: ["aws:pass"],
///         statelessFragmentDefaultActions: ["aws:drop"],
///         tlsInspectionConfigurationArn: Promise.all([currentGetPartition, current, currentGetCallerIdentity]).then(([currentGetPartition, current, currentGetCallerIdentity]) => `arn:${currentGetPartition.partition}:network-firewall:${current.region}:${currentGetCallerIdentity.accountId}:tls-configuration/example`),
///     },
///     name: "example",
///     tags: {
///         Tag1: "Value1",
///         Tag2: "Value2",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_region()
/// current_get_partition = aws.get_partition()
/// current_get_caller_identity = aws.get_caller_identity()
/// example = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "stateless_rule_group_references": [{
///             "priority": 1,
///             "resource_arn": example_aws_networkfirewall_rule_group["arn"],
///         }],
///         "stateless_default_actions": ["aws:pass"],
///         "stateless_fragment_default_actions": ["aws:drop"],
///         "tls_inspection_configuration_arn": f"arn:{current_get_partition.partition}:network-firewall:{current.region}:{current_get_caller_identity.account_id}:tls-configuration/example",
///     },
///     name="example",
///     tags={
///         "Tag1": "Value1",
///         "Tag2": "Value2",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetRegion.Invoke();
///
///     var currentGetPartition = Aws.GetPartition.Invoke();
///
///     var currentGetCallerIdentity = Aws.GetCallerIdentity.Invoke();
///
///     var example = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             StatelessRuleGroupReferences = new[]
///             {
///                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs
///                 {
///                     Priority = 1,
///                     ResourceArn = exampleAwsNetworkfirewallRuleGroup.Arn,
///                 },
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:pass",
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:drop",
///             },
///             TlsInspectionConfigurationArn = Output.Tuple(currentGetPartition, current, currentGetCallerIdentity).Apply(values =>
///             {
///                 var currentGetPartition = values.Item1;
///                 var current = values.Item2;
///                 var currentGetCallerIdentity = values.Item3;
///                 return $"arn:{currentGetPartition.Apply(getPartitionResult => getPartitionResult.Partition)}:network-firewall:{current.Apply(getRegionResult => getRegionResult.Region)}:{currentGetCallerIdentity.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId)}:tls-configuration/example";
///             }),
///         },
///         Name = "example",
///         Tags =
///         {
///             { "Tag1", "Value1" },
///             { "Tag2", "Value2" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetPartition, err := aws.GetPartition(ctx, &aws.GetPartitionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetCallerIdentity, err := aws.GetCallerIdentity(ctx, &aws.GetCallerIdentityArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				StatelessRuleGroupReferences: networkfirewall.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArray{
/// 					&networkfirewall.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs{
/// 						Priority:    pulumi.Int(1),
/// 						ResourceArn: pulumi.Any(exampleAwsNetworkfirewallRuleGroup.Arn),
/// 					},
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:pass"),
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:drop"),
/// 				},
/// 				TlsInspectionConfigurationArn: pulumi.Sprintf("arn:%v:network-firewall:%v:%v:tls-configuration/example", currentGetPartition.Partition, current.Region, currentGetCallerIdentity.AccountId),
/// 			},
/// 			Name: pulumi.String("example"),
/// 			Tags: pulumi.StringMap{
/// 				"Tag1": pulumi.String("Value1"),
/// 				"Tag2": pulumi.String("Value2"),
/// 			},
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
/// data "aws_region" "current" {
/// }
/// data "aws_partition" "currentGetPartition" {
/// }
/// data "aws_caller_identity" "currentGetCallerIdentity" {
/// }
///
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     stateless_rule_group_reference {
///       priority     = 1
///       resource_arn = exampleAwsNetworkfirewallRuleGroup.arn
///     }
///     stateless_default_actions          = ["aws:pass"]
///     stateless_fragment_default_actions = ["aws:drop"]
///     tls_inspection_configuration_arn   ="arn:${data.aws_partition.currentGetPartition.partition}:network-firewall:${data.aws_region.current.region}:${data.aws_caller_identity.currentGetCallerIdentity.account_id}:tls-configuration/example"
///   }
///   name = "example"
///   tags = {
///     "Tag1" = "Value1"
///     "Tag2" = "Value2"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.inputs.GetPartitionArgs;
/// import com.pulumi.aws.inputs.GetCallerIdentityArgs;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs;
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
///         final var current = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         final var currentGetPartition = AwsFunctions.getPartition(GetPartitionArgs.builder()
///             .build());
///
///         final var currentGetCallerIdentity = AwsFunctions.getCallerIdentity(GetCallerIdentityArgs.builder()
///             .build());
///
///         var example = new FirewallPolicy("example", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .statelessRuleGroupReferences(FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs.builder()
///                     .priority(1)
///                     .resourceArn(exampleAwsNetworkfirewallRuleGroup.get("arn"))
///                     .build())
///                 .statelessDefaultActions("aws:pass")
///                 .statelessFragmentDefaultActions("aws:drop")
///                 .tlsInspectionConfigurationArn(String.format("arn:%s:network-firewall:%s:%s:tls-configuration/example", currentGetPartition.partition(),current.region(),currentGetCallerIdentity.accountId()))
///                 .build())
///             .name("example")
///             .tags(Map.ofEntries(
///                 Map.entry("Tag1", "Value1"),
///                 Map.entry("Tag2", "Value2")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkfirewall:FirewallPolicy
///     properties:
///       firewallPolicy:
///         statelessRuleGroupReferences:
///           - priority: 1
///             resourceArn: ${exampleAwsNetworkfirewallRuleGroup.arn}
///         statelessDefaultActions:
///           - aws:pass
///         statelessFragmentDefaultActions:
///           - aws:drop
///         tlsInspectionConfigurationArn: arn:${currentGetPartition.partition}:network-firewall:${current.region}:${currentGetCallerIdentity.accountId}:tls-configuration/example
///       name: example
///       tags:
///         Tag1: Value1
///         Tag2: Value2
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
///   currentGetPartition:
///     fn::invoke:
///       function: aws:getPartition
///       arguments: {}
///   currentGetCallerIdentity:
///     fn::invoke:
///       function: aws:getCallerIdentity
///       arguments: {}
/// ```
///
///
/// ### Policy with a HOME_NET Override
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         policyVariables: {
///             ruleVariables: [{
///                 ipSet: {
///                     definitions: [
///                         "10.0.0.0/16",
///                         "10.1.0.0/24",
///                     ],
///                 },
///                 key: "HOME_NET",
///             }],
///         },
///         statelessRuleGroupReferences: [{
///             priority: 1,
///             resourceArn: exampleAwsNetworkfirewallRuleGroup.arn,
///         }],
///         statelessDefaultActions: ["aws:pass"],
///         statelessFragmentDefaultActions: ["aws:drop"],
///     },
///     name: "example",
///     tags: {
///         Tag1: "Value1",
///         Tag2: "Value2",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "policy_variables": {
///             "rule_variables": [{
///                 "ip_set": {
///                     "definitions": [
///                         "10.0.0.0/16",
///                         "10.1.0.0/24",
///                     ],
///                 },
///                 "key": "HOME_NET",
///             }],
///         },
///         "stateless_rule_group_references": [{
///             "priority": 1,
///             "resource_arn": example_aws_networkfirewall_rule_group["arn"],
///         }],
///         "stateless_default_actions": ["aws:pass"],
///         "stateless_fragment_default_actions": ["aws:drop"],
///     },
///     name="example",
///     tags={
///         "Tag1": "Value1",
///         "Tag2": "Value2",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             PolicyVariables = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyPolicyVariablesArgs
///             {
///                 RuleVariables = new[]
///                 {
///                     new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableArgs
///                     {
///                         IpSet = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSetArgs
///                         {
///                             Definitions = new[]
///                             {
///                                 "10.0.0.0/16",
///                                 "10.1.0.0/24",
///                             },
///                         },
///                         Key = "HOME_NET",
///                     },
///                 },
///             },
///             StatelessRuleGroupReferences = new[]
///             {
///                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs
///                 {
///                     Priority = 1,
///                     ResourceArn = exampleAwsNetworkfirewallRuleGroup.Arn,
///                 },
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:pass",
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:drop",
///             },
///         },
///         Name = "example",
///         Tags =
///         {
///             { "Tag1", "Value1" },
///             { "Tag2", "Value2" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				PolicyVariables: &networkfirewall.FirewallPolicyFirewallPolicyPolicyVariablesArgs{
/// 					RuleVariables: networkfirewall.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableArray{
/// 						&networkfirewall.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableArgs{
/// 							IpSet: &networkfirewall.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSetArgs{
/// 								Definitions: pulumi.StringArray{
/// 									pulumi.String("10.0.0.0/16"),
/// 									pulumi.String("10.1.0.0/24"),
/// 								},
/// 							},
/// 							Key: pulumi.String("HOME_NET"),
/// 						},
/// 					},
/// 				},
/// 				StatelessRuleGroupReferences: networkfirewall.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArray{
/// 					&networkfirewall.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs{
/// 						Priority:    pulumi.Int(1),
/// 						ResourceArn: pulumi.Any(exampleAwsNetworkfirewallRuleGroup.Arn),
/// 					},
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:pass"),
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:drop"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
/// 			Tags: pulumi.StringMap{
/// 				"Tag1": pulumi.String("Value1"),
/// 				"Tag2": pulumi.String("Value2"),
/// 			},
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
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     policy_variables {
///       rule_variables {
///         ip_set {
///           definition = ["10.0.0.0/16", "10.1.0.0/24"]
///         }
///         key = "HOME_NET"
///       }
///     }
///     stateless_rule_group_reference {
///       priority     = 1
///       resource_arn = exampleAwsNetworkfirewallRuleGroup.arn
///     }
///     stateless_default_actions          = ["aws:pass"]
///     stateless_fragment_default_actions = ["aws:drop"]
///   }
///   name = "example"
///   tags = {
///     "Tag1" = "Value1"
///     "Tag2" = "Value2"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyPolicyVariablesArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSetArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs;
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
///         var example = new FirewallPolicy("example", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .policyVariables(FirewallPolicyFirewallPolicyPolicyVariablesArgs.builder()
///                     .ruleVariables(FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableArgs.builder()
///                         .ipSet(FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSetArgs.builder()
///                             .definitions(
///                                 "10.0.0.0/16",
///                                 "10.1.0.0/24")
///                             .build())
///                         .key("HOME_NET")
///                         .build())
///                     .build())
///                 .statelessRuleGroupReferences(FirewallPolicyFirewallPolicyStatelessRuleGroupReferenceArgs.builder()
///                     .priority(1)
///                     .resourceArn(exampleAwsNetworkfirewallRuleGroup.get("arn"))
///                     .build())
///                 .statelessDefaultActions("aws:pass")
///                 .statelessFragmentDefaultActions("aws:drop")
///                 .build())
///             .name("example")
///             .tags(Map.ofEntries(
///                 Map.entry("Tag1", "Value1"),
///                 Map.entry("Tag2", "Value2")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkfirewall:FirewallPolicy
///     properties:
///       firewallPolicy:
///         policyVariables:
///           ruleVariables:
///             - ipSet:
///                 definitions:
///                   - 10.0.0.0/16
///                   - 10.1.0.0/24
///               key: HOME_NET
///         statelessRuleGroupReferences:
///           - priority: 1
///             resourceArn: ${exampleAwsNetworkfirewallRuleGroup.arn}
///         statelessDefaultActions:
///           - aws:pass
///         statelessFragmentDefaultActions:
///           - aws:drop
///       name: example
///       tags:
///         Tag1: Value1
///         Tag2: Value2
/// ```
///
///
/// ### Policy with Route 53 Resolved IP Validation
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.route53.ResolverFirewallRuleGroup("example", {name: "example"});
/// const exampleFirewallPolicy = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         route53ResolvedIpValidation: {
///             action: "DROP",
///             dnsExpiryExceptionPolicy: "CONTINUE",
///             dnsFirewallRuleGroupId: example.id,
///             sourceIpRanges: ["10.0.0.0/16"],
///         },
///         statelessDefaultActions: ["aws:forward_to_sfe"],
///         statelessFragmentDefaultActions: ["aws:forward_to_sfe"],
///     },
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.route53.ResolverFirewallRuleGroup("example", name="example")
/// example_firewall_policy = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "route53_resolved_ip_validation": {
///             "action": "DROP",
///             "dns_expiry_exception_policy": "CONTINUE",
///             "dns_firewall_rule_group_id": example.id,
///             "source_ip_ranges": ["10.0.0.0/16"],
///         },
///         "stateless_default_actions": ["aws:forward_to_sfe"],
///         "stateless_fragment_default_actions": ["aws:forward_to_sfe"],
///     },
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Route53.ResolverFirewallRuleGroup("example", new()
///     {
///         Name = "example",
///     });
///
///     var exampleFirewallPolicy = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             Route53ResolvedIpValidation = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyRoute53ResolvedIpValidationArgs
///             {
///                 Action = "DROP",
///                 DnsExpiryExceptionPolicy = "CONTINUE",
///                 DnsFirewallRuleGroupId = example.Id,
///                 SourceIpRanges = new[]
///                 {
///                     "10.0.0.0/16",
///                 },
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:forward_to_sfe",
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:forward_to_sfe",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/route53"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := route53.NewResolverFirewallRuleGroup(ctx, "example", &route53.ResolverFirewallRuleGroupArgs{
/// 			Name: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				Route53ResolvedIpValidation: &networkfirewall.FirewallPolicyFirewallPolicyRoute53ResolvedIpValidationArgs{
/// 					Action:                   pulumi.String("DROP"),
/// 					DnsExpiryExceptionPolicy: pulumi.String("CONTINUE"),
/// 					DnsFirewallRuleGroupId:   example.ID(),
/// 					SourceIpRanges: pulumi.StringArray{
/// 						pulumi.String("10.0.0.0/16"),
/// 					},
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:forward_to_sfe"),
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:forward_to_sfe"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// resource "aws_route53_resolver_firewall_rule_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "example"
/// }
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     route53_resolved_ip_validation {
///       action                      = "DROP"
///       dns_expiry_exception_policy = "CONTINUE"
///       dns_firewall_rule_group_id  = aws_route53_resolver_firewall_rule_group.example.id
///       source_ip_ranges            = ["10.0.0.0/16"]
///     }
///     stateless_default_actions          = ["aws:forward_to_sfe"]
///     stateless_fragment_default_actions = ["aws:forward_to_sfe"]
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.route53.ResolverFirewallRuleGroup;
/// import com.pulumi.aws.route53.ResolverFirewallRuleGroupArgs;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyRoute53ResolvedIpValidationArgs;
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
///         var example = new ResolverFirewallRuleGroup("example", ResolverFirewallRuleGroupArgs.builder()
///             .name("example")
///             .build());
///
///         var exampleFirewallPolicy = new FirewallPolicy("exampleFirewallPolicy", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .route53ResolvedIpValidation(FirewallPolicyFirewallPolicyRoute53ResolvedIpValidationArgs.builder()
///                     .action("DROP")
///                     .dnsExpiryExceptionPolicy("CONTINUE")
///                     .dnsFirewallRuleGroupId(example.id())
///                     .sourceIpRanges("10.0.0.0/16")
///                     .build())
///                 .statelessDefaultActions("aws:forward_to_sfe")
///                 .statelessFragmentDefaultActions("aws:forward_to_sfe")
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:route53:ResolverFirewallRuleGroup
///     properties:
///       name: example
///   exampleFirewallPolicy:
///     type: aws:networkfirewall:FirewallPolicy
///     name: example
///     properties:
///       firewallPolicy:
///         route53ResolvedIpValidation:
///           action: DROP
///           dnsExpiryExceptionPolicy: CONTINUE
///           dnsFirewallRuleGroupId: ${example.id}
///           sourceIpRanges:
///             - 10.0.0.0/16
///         statelessDefaultActions:
///           - aws:forward_to_sfe
///         statelessFragmentDefaultActions:
///           - aws:forward_to_sfe
///       name: example
/// ```
///
///
/// ### Policy with a Custom Action for Stateless Inspection
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         statelessCustomActions: [{
///             actionDefinition: {
///                 publishMetricAction: {
///                     dimensions: [{
///                         value: "1",
///                     }],
///                 },
///             },
///             actionName: "ExampleCustomAction",
///         }],
///         statelessDefaultActions: [
///             "aws:pass",
///             "ExampleCustomAction",
///         ],
///         statelessFragmentDefaultActions: ["aws:drop"],
///     },
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "stateless_custom_actions": [{
///             "action_definition": {
///                 "publish_metric_action": {
///                     "dimensions": [{
///                         "value": "1",
///                     }],
///                 },
///             },
///             "action_name": "ExampleCustomAction",
///         }],
///         "stateless_default_actions": [
///             "aws:pass",
///             "ExampleCustomAction",
///         ],
///         "stateless_fragment_default_actions": ["aws:drop"],
///     },
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             StatelessCustomActions = new[]
///             {
///                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessCustomActionArgs
///                 {
///                     ActionDefinition = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionArgs
///                     {
///                         PublishMetricAction = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionArgs
///                         {
///                             Dimensions = new[]
///                             {
///                                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimensionArgs
///                                 {
///                                     Value = "1",
///                                 },
///                             },
///                         },
///                     },
///                     ActionName = "ExampleCustomAction",
///                 },
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:pass",
///                 "ExampleCustomAction",
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:drop",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				StatelessCustomActions: networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionArray{
/// 					&networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionArgs{
/// 						ActionDefinition: &networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionArgs{
/// 							PublishMetricAction: &networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionArgs{
/// 								Dimensions: networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimensionArray{
/// 									&networkfirewall.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimensionArgs{
/// 										Value: pulumi.String("1"),
/// 									},
/// 								},
/// 							},
/// 						},
/// 						ActionName: pulumi.String("ExampleCustomAction"),
/// 					},
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:pass"),
/// 					pulumi.String("ExampleCustomAction"),
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:drop"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     stateless_custom_action {
///       action_definition {
///         publish_metric_action {
///           dimension {
///             value = "1"
///           }
///         }
///       }
///       action_name = "ExampleCustomAction"
///     }
///     stateless_default_actions          = ["aws:pass", "ExampleCustomAction"]
///     stateless_fragment_default_actions = ["aws:drop"]
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessCustomActionArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimensionArgs;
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
///         var example = new FirewallPolicy("example", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .statelessCustomActions(FirewallPolicyFirewallPolicyStatelessCustomActionArgs.builder()
///                     .actionDefinition(FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionArgs.builder()
///                         .publishMetricAction(FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionArgs.builder()
///                             .dimensions(FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimensionArgs.builder()
///                                 .value("1")
///                                 .build())
///                             .build())
///                         .build())
///                     .actionName("ExampleCustomAction")
///                     .build())
///                 .statelessDefaultActions(
///                     "aws:pass",
///                     "ExampleCustomAction")
///                 .statelessFragmentDefaultActions("aws:drop")
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkfirewall:FirewallPolicy
///     properties:
///       firewallPolicy:
///         statelessCustomActions:
///           - actionDefinition:
///               publishMetricAction:
///                 dimensions:
///                   - value: '1'
///             actionName: ExampleCustomAction
///         statelessDefaultActions:
///           - aws:pass
///           - ExampleCustomAction
///         statelessFragmentDefaultActions:
///           - aws:drop
///       name: example
/// ```
///
///
/// ### Policy with Active Threat Defense in Action Order
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getRegion({});
/// const currentGetPartition = aws.getPartition({});
/// const example = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         statefulRuleGroupReferences: [{
///             deepThreatInspection: "true",
///             resourceArn: Promise.all([currentGetPartition, current]).then(([currentGetPartition, current]) => `arn:${currentGetPartition.partition}:network-firewall:${current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder`),
///         }],
///         statelessFragmentDefaultActions: ["aws:drop"],
///         statelessDefaultActions: ["aws:pass"],
///     },
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_region()
/// current_get_partition = aws.get_partition()
/// example = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "stateful_rule_group_references": [{
///             "deep_threat_inspection": "true",
///             "resource_arn": f"arn:{current_get_partition.partition}:network-firewall:{current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder",
///         }],
///         "stateless_fragment_default_actions": ["aws:drop"],
///         "stateless_default_actions": ["aws:pass"],
///     },
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetRegion.Invoke();
///
///     var currentGetPartition = Aws.GetPartition.Invoke();
///
///     var example = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             StatefulRuleGroupReferences = new[]
///             {
///                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs
///                 {
///                     DeepThreatInspection = "true",
///                     ResourceArn = Output.Tuple(currentGetPartition, current).Apply(values =>
///                     {
///                         var currentGetPartition = values.Item1;
///                         var current = values.Item2;
///                         return $"arn:{currentGetPartition.Apply(getPartitionResult => getPartitionResult.Partition)}:network-firewall:{current.Apply(getRegionResult => getRegionResult.Region)}:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder";
///                     }),
///                 },
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:drop",
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:pass",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetPartition, err := aws.GetPartition(ctx, &aws.GetPartitionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				StatefulRuleGroupReferences: networkfirewall.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArray{
/// 					&networkfirewall.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs{
/// 						DeepThreatInspection: pulumi.String("true"),
/// 						ResourceArn:          pulumi.Sprintf("arn:%v:network-firewall:%v:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder", currentGetPartition.Partition, current.Region),
/// 					},
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:drop"),
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:pass"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// data "aws_region" "current" {
/// }
/// data "aws_partition" "currentGetPartition" {
/// }
///
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     stateful_rule_group_reference {
///       deep_threat_inspection = true
///       resource_arn           ="arn:${data.aws_partition.currentGetPartition.partition}:network-firewall:${data.aws_region.current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder"
///     }
///     stateless_fragment_default_actions = ["aws:drop"]
///     stateless_default_actions          = ["aws:pass"]
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.inputs.GetPartitionArgs;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs;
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
///         final var current = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         final var currentGetPartition = AwsFunctions.getPartition(GetPartitionArgs.builder()
///             .build());
///
///         var example = new FirewallPolicy("example", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .statefulRuleGroupReferences(FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs.builder()
///                     .deepThreatInspection("true")
///                     .resourceArn(String.format("arn:%s:network-firewall:%s:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder", currentGetPartition.partition(),current.region()))
///                     .build())
///                 .statelessFragmentDefaultActions("aws:drop")
///                 .statelessDefaultActions("aws:pass")
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkfirewall:FirewallPolicy
///     properties:
///       firewallPolicy:
///         statefulRuleGroupReferences:
///           - deepThreatInspection: true
///             resourceArn: arn:${currentGetPartition.partition}:network-firewall:${current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureActionOrder
///         statelessFragmentDefaultActions:
///           - aws:drop
///         statelessDefaultActions:
///           - aws:pass
///       name: example
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
///   currentGetPartition:
///     fn::invoke:
///       function: aws:getPartition
///       arguments: {}
/// ```
///
///
/// ### Policy with Active Threat Defense in Strict Order
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getRegion({});
/// const currentGetPartition = aws.getPartition({});
/// const example = new aws.networkfirewall.FirewallPolicy("example", {
///     firewallPolicy: {
///         statefulEngineOptions: {
///             ruleOrder: "STRICT_ORDER",
///         },
///         statefulRuleGroupReferences: [{
///             deepThreatInspection: "false",
///             priority: 1,
///             resourceArn: Promise.all([currentGetPartition, current]).then(([currentGetPartition, current]) => `arn:${currentGetPartition.partition}:network-firewall:${current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder`),
///         }],
///         statelessFragmentDefaultActions: ["aws:drop"],
///         statelessDefaultActions: ["aws:pass"],
///     },
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_region()
/// current_get_partition = aws.get_partition()
/// example = aws.networkfirewall.FirewallPolicy("example",
///     firewall_policy={
///         "stateful_engine_options": {
///             "rule_order": "STRICT_ORDER",
///         },
///         "stateful_rule_group_references": [{
///             "deep_threat_inspection": "false",
///             "priority": 1,
///             "resource_arn": f"arn:{current_get_partition.partition}:network-firewall:{current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder",
///         }],
///         "stateless_fragment_default_actions": ["aws:drop"],
///         "stateless_default_actions": ["aws:pass"],
///     },
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetRegion.Invoke();
///
///     var currentGetPartition = Aws.GetPartition.Invoke();
///
///     var example = new Aws.NetworkFirewall.FirewallPolicy("example", new()
///     {
///         FirewallPolicyConfiguration = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyArgs
///         {
///             StatefulEngineOptions = new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatefulEngineOptionsArgs
///             {
///                 RuleOrder = "STRICT_ORDER",
///             },
///             StatefulRuleGroupReferences = new[]
///             {
///                 new Aws.NetworkFirewall.Inputs.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs
///                 {
///                     DeepThreatInspection = "false",
///                     Priority = 1,
///                     ResourceArn = Output.Tuple(currentGetPartition, current).Apply(values =>
///                     {
///                         var currentGetPartition = values.Item1;
///                         var current = values.Item2;
///                         return $"arn:{currentGetPartition.Apply(getPartitionResult => getPartitionResult.Partition)}:network-firewall:{current.Apply(getRegionResult => getRegionResult.Region)}:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder";
///                     }),
///                 },
///             },
///             StatelessFragmentDefaultActions = new[]
///             {
///                 "aws:drop",
///             },
///             StatelessDefaultActions = new[]
///             {
///                 "aws:pass",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkfirewall"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetPartition, err := aws.GetPartition(ctx, &aws.GetPartitionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = networkfirewall.NewFirewallPolicy(ctx, "example", &networkfirewall.FirewallPolicyArgs{
/// 			FirewallPolicy: &networkfirewall.FirewallPolicyFirewallPolicyArgs{
/// 				StatefulEngineOptions: &networkfirewall.FirewallPolicyFirewallPolicyStatefulEngineOptionsArgs{
/// 					RuleOrder: pulumi.String("STRICT_ORDER"),
/// 				},
/// 				StatefulRuleGroupReferences: networkfirewall.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArray{
/// 					&networkfirewall.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs{
/// 						DeepThreatInspection: pulumi.String("false"),
/// 						Priority:             pulumi.Int(1),
/// 						ResourceArn:          pulumi.Sprintf("arn:%v:network-firewall:%v:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder", currentGetPartition.Partition, current.Region),
/// 					},
/// 				},
/// 				StatelessFragmentDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:drop"),
/// 				},
/// 				StatelessDefaultActions: pulumi.StringArray{
/// 					pulumi.String("aws:pass"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// data "aws_region" "current" {
/// }
/// data "aws_partition" "currentGetPartition" {
/// }
///
/// resource "aws_networkfirewall_firewall_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   firewall_policy {
///     stateful_engine_options {
///       rule_order = "STRICT_ORDER"
///     }
///     stateful_rule_group_reference {
///       deep_threat_inspection = false
///       priority               = 1
///       resource_arn           ="arn:${data.aws_partition.currentGetPartition.partition}:network-firewall:${data.aws_region.current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder"
///     }
///     stateless_fragment_default_actions = ["aws:drop"]
///     stateless_default_actions          = ["aws:pass"]
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.inputs.GetPartitionArgs;
/// import com.pulumi.aws.networkfirewall.FirewallPolicy;
/// import com.pulumi.aws.networkfirewall.FirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatefulEngineOptionsArgs;
/// import com.pulumi.aws.networkfirewall.inputs.FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs;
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
///         final var current = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         final var currentGetPartition = AwsFunctions.getPartition(GetPartitionArgs.builder()
///             .build());
///
///         var example = new FirewallPolicy("example", FirewallPolicyArgs.builder()
///             .firewallPolicy(FirewallPolicyFirewallPolicyArgs.builder()
///                 .statefulEngineOptions(FirewallPolicyFirewallPolicyStatefulEngineOptionsArgs.builder()
///                     .ruleOrder("STRICT_ORDER")
///                     .build())
///                 .statefulRuleGroupReferences(FirewallPolicyFirewallPolicyStatefulRuleGroupReferenceArgs.builder()
///                     .deepThreatInspection("false")
///                     .priority(1)
///                     .resourceArn(String.format("arn:%s:network-firewall:%s:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder", currentGetPartition.partition(),current.region()))
///                     .build())
///                 .statelessFragmentDefaultActions("aws:drop")
///                 .statelessDefaultActions("aws:pass")
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkfirewall:FirewallPolicy
///     properties:
///       firewallPolicy:
///         statefulEngineOptions:
///           ruleOrder: STRICT_ORDER
///         statefulRuleGroupReferences:
///           - deepThreatInspection: false
///             priority: 1
///             resourceArn: arn:${currentGetPartition.partition}:network-firewall:${current.region}:aws-managed:stateful-rulegroup/AttackInfrastructureStrictOrder
///         statelessFragmentDefaultActions:
///           - aws:drop
///         statelessDefaultActions:
///           - aws:pass
///       name: example
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
///   currentGetPartition:
///     fn::invoke:
///       function: aws:getPartition
///       arguments: {}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Network Firewall Policies using their `arn`. For example:
///
/// ```sh
/// $ pulumi import aws:networkfirewall/firewallPolicy:FirewallPolicy example arn:aws:network-firewall:us-west-1:123456789012:firewall-policy/example
/// ```
class FirewallPolicy extends pulumi.CustomResource {
  /// ARN that identifies the firewall policy.
  late final pulumi.Output<String> arn;
  /// Friendly description of the firewall policy.
  late final pulumi.Output<String?> description;
  /// KMS encryption configuration settings. See `encryptionConfiguration` Block below for details.
  late final pulumi.Output<FirewallPolicyEncryptionConfiguration?> encryptionConfiguration;
  /// Configuration block describing the rule groups and policy actions to use in the firewall policy. See `firewallPolicy` Block below for details.
  late final pulumi.Output<FirewallPolicyFirewallPolicy> firewallPolicy;
  /// Friendly name of the firewall policy.
  late final pulumi.Output<String> name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// String token used when updating a firewall policy.
  late final pulumi.Output<String> updateToken;

  /// Creates a new [FirewallPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FirewallPolicy]. {@macro pulumi_networkfirewall_firewall_policy_firewall_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FirewallPolicy(
    String name, {
    FirewallPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:networkfirewall/firewallPolicy:FirewallPolicy',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<FirewallPolicyEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    firewallPolicy = registerOutput<FirewallPolicyFirewallPolicy>('firewallPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyFirewallPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    updateToken = registerOutput<String>('updateToken');
  }

  /// Gets an existing [FirewallPolicy] resource's state with the given [name] and [id].
  static FirewallPolicy get(
    String name,
    pulumi.Input<String> id, {
    FirewallPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return FirewallPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  FirewallPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:networkfirewall/firewallPolicy:FirewallPolicy',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<FirewallPolicyEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    firewallPolicy = registerOutput<FirewallPolicyFirewallPolicy>('firewallPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyFirewallPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    updateToken = registerOutput<String>('updateToken');
  }

  /// Creates a typed reference to an existing [FirewallPolicy] resource.
  FirewallPolicy.reference(String urn)
    : super(
        'aws:networkfirewall/firewallPolicy:FirewallPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<FirewallPolicyEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    firewallPolicy = registerOutput<FirewallPolicyFirewallPolicy>('firewallPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return FirewallPolicyFirewallPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    updateToken = registerOutput<String>('updateToken');
  }
}
