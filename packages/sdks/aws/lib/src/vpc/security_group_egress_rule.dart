import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_group_egress_rule_args.dart';
import 'security_group_egress_rule_state.dart';

/// Manages an outbound (egress) rule for a security group.
///
/// When specifying an outbound rule for your security group in a VPC, the configuration must include a destination for the traffic.
///
/// &gt; **NOTE:** Using `aws.vpc.SecurityGroupEgressRule` and `aws.vpc.SecurityGroupIngressRule` resources is the current best practice. Avoid using the `aws.ec2.SecurityGroupRule` resource and the `ingress` and `egress` arguments of the `aws.ec2.SecurityGroup` resource for configuring in-line rules, as they struggle with managing multiple CIDR blocks, and tags and descriptions due to the historical lack of unique IDs.
///
/// &gt; **WARNING:** You should not use the `aws.vpc.SecurityGroupEgressRule` and `aws.vpc.SecurityGroupIngressRule` resources in conjunction with the `aws.ec2.SecurityGroup` resource with _in-line rules_ (using the `ingress` and `egress` arguments of `aws.ec2.SecurityGroup`) or the `aws.ec2.SecurityGroupRule` resource. Doing so may cause rule conflicts, perpetual differences, and result in rules being overwritten.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.vpc.SecurityGroupEgressRule("example", {
///     securityGroupId: exampleAwsSecurityGroup.id,
///     cidrIpv4: "10.0.0.0/8",
///     fromPort: 80,
///     ipProtocol: "tcp",
///     toPort: 80,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.vpc.SecurityGroupEgressRule("example",
///     security_group_id=example_aws_security_group["id"],
///     cidr_ipv4="10.0.0.0/8",
///     from_port=80,
///     ip_protocol="tcp",
///     to_port=80)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Vpc.SecurityGroupEgressRule("example", new()
///     {
///         SecurityGroupId = exampleAwsSecurityGroup.Id,
///         CidrIpv4 = "10.0.0.0/8",
///         FromPort = 80,
///         IpProtocol = "tcp",
///         ToPort = 80,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/vpc"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := vpc.NewSecurityGroupEgressRule(ctx, "example", &vpc.SecurityGroupEgressRuleArgs{
/// 			SecurityGroupId: pulumi.Any(exampleAwsSecurityGroup.Id),
/// 			CidrIpv4:        pulumi.String("10.0.0.0/8"),
/// 			FromPort:        pulumi.Int(80),
/// 			IpProtocol:      pulumi.String("tcp"),
/// 			ToPort:          pulumi.Int(80),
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
/// resource "aws_vpc_security_group_egress_rule" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   security_group_id = exampleAwsSecurityGroup.id
///   cidr_ipv4         = "10.0.0.0/8"
///   from_port         = 80
///   ip_protocol       = "tcp"
///   to_port           = 80
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.vpc.SecurityGroupEgressRule;
/// import com.pulumi.aws.vpc.SecurityGroupEgressRuleArgs;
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
///         var example = new SecurityGroupEgressRule("example", SecurityGroupEgressRuleArgs.builder()
///             .securityGroupId(exampleAwsSecurityGroup.get("id"))
///             .cidrIpv4("10.0.0.0/8")
///             .fromPort(80)
///             .ipProtocol("tcp")
///             .toPort(80)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:vpc:SecurityGroupEgressRule
///     properties:
///       securityGroupId: ${exampleAwsSecurityGroup.id}
///       cidrIpv4: 10.0.0.0/8
///       fromPort: 80
///       ipProtocol: tcp
///       toPort: 80
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `id` - (String) ID of the security group rule.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import security group egress rules using the `securityGroupRuleId`. For example:
///
/// ```sh
/// $ pulumi import aws:vpc/securityGroupEgressRule:SecurityGroupEgressRule example sgr-02108b27edd666983
/// ```
class SecurityGroupEgressRule extends pulumi.CustomResource {
  /// ARN of the security group rule.
  late final pulumi.Output<String> arn;

  /// Destination IPv4 CIDR range.
  late final pulumi.Output<String?> cidrIpv4;

  /// Destination IPv6 CIDR range.
  late final pulumi.Output<String?> cidrIpv6;

  /// Security group rule description.
  late final pulumi.Output<String?> description;

  /// Start of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 type.
  late final pulumi.Output<int?> fromPort;

  /// IP protocol name or number. Use `-1` to specify all protocols. Note that if `ipProtocol` is set to `-1`, it translates to all protocols, all port ranges, and `fromPort` and `toPort` values should not be defined.
  late final pulumi.Output<String> ipProtocol;

  /// ID of the destination prefix list.
  late final pulumi.Output<String?> prefixListId;

  /// Destination security group that is referenced in the rule.
  late final pulumi.Output<String?> referencedSecurityGroupId;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ID of the security group.
  late final pulumi.Output<String> securityGroupId;

  /// ID of the security group rule.
  late final pulumi.Output<String> securityGroupRuleId;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// End of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 code.
  ///
  /// &gt; **Note** Although `cidrIpv4`, `cidrIpv6`, `prefixListId`, and `referencedSecurityGroupId` are all marked as optional, you *must* provide one of them in order to configure the destination of the traffic. The `fromPort` and `toPort` arguments are required unless `ipProtocol` is set to `-1` or `icmpv6`.
  late final pulumi.Output<int?> toPort;

  /// Creates a new [SecurityGroupEgressRule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SecurityGroupEgressRule]. {@macro pulumi_vpc_security_group_egress_rule_security_group_egress_rule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SecurityGroupEgressRule(
    String name, {
    SecurityGroupEgressRuleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:vpc/securityGroupEgressRule:SecurityGroupEgressRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    cidrIpv4 = registerOutput<String?>('cidrIpv4');
    cidrIpv6 = registerOutput<String?>('cidrIpv6');
    description = registerOutput<String?>('description');
    fromPort = registerOutput<int?>('fromPort');
    ipProtocol = registerOutput<String>('ipProtocol');
    prefixListId = registerOutput<String?>('prefixListId');
    referencedSecurityGroupId = registerOutput<String?>(
      'referencedSecurityGroupId',
    );
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
    securityGroupRuleId = registerOutput<String>('securityGroupRuleId');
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
    toPort = registerOutput<int?>('toPort');
  }

  /// Gets an existing [SecurityGroupEgressRule] resource's state with the given [name] and [id].
  static SecurityGroupEgressRule get(
    String name,
    pulumi.Input<String> id, {
    SecurityGroupEgressRuleState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return SecurityGroupEgressRule._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  SecurityGroupEgressRule._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:vpc/securityGroupEgressRule:SecurityGroupEgressRule',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    cidrIpv4 = registerOutput<String?>('cidrIpv4');
    cidrIpv6 = registerOutput<String?>('cidrIpv6');
    description = registerOutput<String?>('description');
    fromPort = registerOutput<int?>('fromPort');
    ipProtocol = registerOutput<String>('ipProtocol');
    prefixListId = registerOutput<String?>('prefixListId');
    referencedSecurityGroupId = registerOutput<String?>(
      'referencedSecurityGroupId',
    );
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
    securityGroupRuleId = registerOutput<String>('securityGroupRuleId');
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
    toPort = registerOutput<int?>('toPort');
  }

  /// Creates a typed reference to an existing [SecurityGroupEgressRule] resource.
  SecurityGroupEgressRule.reference(String urn)
    : super(
        'aws:vpc/securityGroupEgressRule:SecurityGroupEgressRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    cidrIpv4 = registerOutput<String?>('cidrIpv4');
    cidrIpv6 = registerOutput<String?>('cidrIpv6');
    description = registerOutput<String?>('description');
    fromPort = registerOutput<int?>('fromPort');
    ipProtocol = registerOutput<String>('ipProtocol');
    prefixListId = registerOutput<String?>('prefixListId');
    referencedSecurityGroupId = registerOutput<String?>(
      'referencedSecurityGroupId',
    );
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
    securityGroupRuleId = registerOutput<String>('securityGroupRuleId');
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
    toPort = registerOutput<int?>('toPort');
  }
}
