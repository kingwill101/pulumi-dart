import 'package:pulumi/pulumi.dart' as pulumi;
import 'network_interface_security_group_attachment_args.dart';
import 'network_interface_security_group_attachment_state.dart';

/// This resource attaches a security group to an Elastic Network Interface (ENI).
/// It can be used to attach a security group to any existing ENI, be it a
/// secondary ENI or one attached as the primary interface on an instance.
///
/// &gt; **NOTE on instances, interfaces, and security groups:** This provider currently
/// provides the capability to assign security groups via the `aws.ec2.Instance`
/// and the `aws.ec2.NetworkInterface` resources. Using this resource in
/// conjunction with security groups provided in-line in those resources will cause
/// conflicts, and will lead to spurious diffs and undefined behavior - please use
/// one or the other.
///
/// ## Example Usage
///
/// The following provides a very basic example of setting up an instance (provided
/// by `instance`) in the default security group, creating a security group
/// (provided by `sg`) and then attaching the security group to the instance's
/// primary network interface via the `aws.ec2.NetworkInterfaceSecurityGroupAttachment` resource,
/// named `sgAttachment`:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const ami = aws.ec2.getAmi({
///     filters: [{
///         name: "name",
///         values: ["amzn-ami-hvm-*"],
///     }],
///     mostRecent: true,
///     owners: ["amazon"],
/// });
/// const instance = new aws.ec2.Instance("instance", {
///     instanceType: aws.ec2.InstanceType.T2_Micro,
///     ami: ami.then(ami => ami.id),
///     tags: {
///         type: "test-instance",
///     },
/// });
/// const sg = new aws.ec2.SecurityGroup("sg", {tags: {
///     type: "test-security-group",
/// }});
/// const sgAttachment = new aws.ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment", {
///     securityGroupId: sg.id,
///     networkInterfaceId: instance.primaryNetworkInterfaceId,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// ami = aws.ec2.get_ami(filters=[{
///         "name": "name",
///         "values": ["amzn-ami-hvm-*"],
///     }],
///     most_recent=True,
///     owners=["amazon"])
/// instance = aws.ec2.Instance("instance",
///     instance_type=aws.ec2.InstanceType.T2_MICRO,
///     ami=ami.id,
///     tags={
///         "type": "test-instance",
///     })
/// sg = aws.ec2.SecurityGroup("sg", tags={
///     "type": "test-security-group",
/// })
/// sg_attachment = aws.ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment",
///     security_group_id=sg.id,
///     network_interface_id=instance.primary_network_interface_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var ami = Aws.Ec2.GetAmi.Invoke(new()
///     {
///         Filters = new[]
///         {
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "name",
///                 Values = new[]
///                 {
///                     "amzn-ami-hvm-*",
///                 },
///             },
///         },
///         MostRecent = true,
///         Owners = new[]
///         {
///             "amazon",
///         },
///     });
///
///     var instance = new Aws.Ec2.Instance("instance", new()
///     {
///         InstanceType = Aws.Ec2.InstanceType.T2_Micro,
///         Ami = ami.Apply(getAmiResult => getAmiResult.Id),
///         Tags =
///         {
///             { "type", "test-instance" },
///         },
///     });
///
///     var sg = new Aws.Ec2.SecurityGroup("sg", new()
///     {
///         Tags =
///         {
///             { "type", "test-security-group" },
///         },
///     });
///
///     var sgAttachment = new Aws.Ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment", new()
///     {
///         SecurityGroupId = sg.Id,
///         NetworkInterfaceId = instance.PrimaryNetworkInterfaceId,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		ami, err := ec2.LookupAmi(ctx, &ec2.LookupAmiArgs{
/// 			Filters: []ec2.GetAmiFilter{
/// 				{
/// 					Name: "name",
/// 					Values: []string{
/// 						"amzn-ami-hvm-*",
/// 					},
/// 				},
/// 			},
/// 			MostRecent: pulumi.BoolRef(true),
/// 			Owners: []string{
/// 				"amazon",
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		instance, err := ec2.NewInstance(ctx, "instance", &ec2.InstanceArgs{
/// 			InstanceType: pulumi.String(ec2.InstanceType_T2_Micro),
/// 			Ami:          pulumi.String(ami.Id),
/// 			Tags: pulumi.StringMap{
/// 				"type": pulumi.String("test-instance"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		sg, err := ec2.NewSecurityGroup(ctx, "sg", &ec2.SecurityGroupArgs{
/// 			Tags: pulumi.StringMap{
/// 				"type": pulumi.String("test-security-group"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewNetworkInterfaceSecurityGroupAttachment(ctx, "sg_attachment", &ec2.NetworkInterfaceSecurityGroupAttachmentArgs{
/// 			SecurityGroupId:    sg.ID(),
/// 			NetworkInterfaceId: instance.PrimaryNetworkInterfaceId,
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
/// data "aws_ec2_ami" "ami" {
///   filters {
///     name   = "name"
///     values = ["amzn-ami-hvm-*"]
///   }
///   most_recent = true
///   owners      = ["amazon"]
/// }
///
/// resource "aws_ec2_instance" "instance" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   instance_type = "t2.micro"
///   ami           = data.aws_ec2_ami.ami.id
///   tags = {
///     "type" = "test-instance"
///   }
/// }
/// resource "aws_ec2_security_group" "sg" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "type" = "test-security-group"
///   }
/// }
/// resource "aws_ec2_network_interface_security_group_attachment" "sg_attachment" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   security_group_id    = aws_ec2_security_group.sg.id
///   network_interface_id = aws_ec2_instance.instance.primary_network_interface_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Ec2Functions;
/// import com.pulumi.aws.ec2.inputs.GetAmiArgs;
/// import com.pulumi.aws.ec2.inputs.GetAmiFilterArgs;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
/// import com.pulumi.aws.ec2.SecurityGroup;
/// import com.pulumi.aws.ec2.SecurityGroupArgs;
/// import com.pulumi.aws.ec2.NetworkInterfaceSecurityGroupAttachment;
/// import com.pulumi.aws.ec2.NetworkInterfaceSecurityGroupAttachmentArgs;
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
///         final var ami = Ec2Functions.getAmi(GetAmiArgs.builder()
///             .filters(GetAmiFilterArgs.builder()
///                 .name("name")
///                 .values("amzn-ami-hvm-*")
///                 .build())
///             .mostRecent(true)
///             .owners("amazon")
///             .build());
///
///         var instance = new Instance("instance", InstanceArgs.builder()
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.T2_Micro)
///             .ami(ami.id())
///             .tags(Map.of("type", "test-instance"))
///             .build());
///
///         var sg = new SecurityGroup("sg", SecurityGroupArgs.builder()
///             .tags(Map.of("type", "test-security-group"))
///             .build());
///
///         var sgAttachment = new NetworkInterfaceSecurityGroupAttachment("sgAttachment", NetworkInterfaceSecurityGroupAttachmentArgs.builder()
///             .securityGroupId(sg.id())
///             .networkInterfaceId(instance.primaryNetworkInterfaceId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   instance:
///     type: aws:ec2:Instance
///     properties:
///       instanceType: t2.micro
///       ami: ${ami.id}
///       tags:
///         type: test-instance
///   sg:
///     type: aws:ec2:SecurityGroup
///     properties:
///       tags:
///         type: test-security-group
///   sgAttachment:
///     type: aws:ec2:NetworkInterfaceSecurityGroupAttachment
///     name: sg_attachment
///     properties:
///       securityGroupId: ${sg.id}
///       networkInterfaceId: ${instance.primaryNetworkInterfaceId}
/// variables:
///   ami:
///     fn::invoke:
///       function: aws:ec2:getAmi
///       arguments:
///         filters:
///           - name: name
///             values:
///               - amzn-ami-hvm-*
///         mostRecent: true
///         owners:
///           - amazon
/// ```
///
///
/// In this example, `instance` is provided by the `aws.ec2.Instance` data source,
/// fetching an external instance, possibly not managed by this provider.
/// `sgAttachment` then attaches to the output instance's `networkInterfaceId`:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const instance = aws.ec2.getInstance({
///     instanceId: "i-1234567890abcdef0",
/// });
/// const sg = new aws.ec2.SecurityGroup("sg", {tags: {
///     type: "test-security-group",
/// }});
/// const sgAttachment = new aws.ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment", {
///     securityGroupId: sg.id,
///     networkInterfaceId: instance.then(instance => instance.networkInterfaceId),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// instance = aws.ec2.get_instance(instance_id="i-1234567890abcdef0")
/// sg = aws.ec2.SecurityGroup("sg", tags={
///     "type": "test-security-group",
/// })
/// sg_attachment = aws.ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment",
///     security_group_id=sg.id,
///     network_interface_id=instance.network_interface_id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var instance = Aws.Ec2.GetInstance.Invoke(new()
///     {
///         InstanceId = "i-1234567890abcdef0",
///     });
///
///     var sg = new Aws.Ec2.SecurityGroup("sg", new()
///     {
///         Tags =
///         {
///             { "type", "test-security-group" },
///         },
///     });
///
///     var sgAttachment = new Aws.Ec2.NetworkInterfaceSecurityGroupAttachment("sg_attachment", new()
///     {
///         SecurityGroupId = sg.Id,
///         NetworkInterfaceId = instance.Apply(getInstanceResult => getInstanceResult.NetworkInterfaceId),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		instance, err := ec2.LookupInstance(ctx, &ec2.LookupInstanceArgs{
/// 			InstanceId: pulumi.StringRef("i-1234567890abcdef0"),
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		sg, err := ec2.NewSecurityGroup(ctx, "sg", &ec2.SecurityGroupArgs{
/// 			Tags: pulumi.StringMap{
/// 				"type": pulumi.String("test-security-group"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewNetworkInterfaceSecurityGroupAttachment(ctx, "sg_attachment", &ec2.NetworkInterfaceSecurityGroupAttachmentArgs{
/// 			SecurityGroupId:    sg.ID(),
/// 			NetworkInterfaceId: pulumi.String(instance.NetworkInterfaceId),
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
/// data "aws_ec2_instance" "instance" {
///   instance_id = "i-1234567890abcdef0"
/// }
///
/// resource "aws_ec2_security_group" "sg" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "type" = "test-security-group"
///   }
/// }
/// resource "aws_ec2_network_interface_security_group_attachment" "sg_attachment" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   security_group_id    = aws_ec2_security_group.sg.id
///   network_interface_id = data.aws_ec2_instance.instance.network_interface_id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Ec2Functions;
/// import com.pulumi.aws.ec2.inputs.GetInstanceArgs;
/// import com.pulumi.aws.ec2.SecurityGroup;
/// import com.pulumi.aws.ec2.SecurityGroupArgs;
/// import com.pulumi.aws.ec2.NetworkInterfaceSecurityGroupAttachment;
/// import com.pulumi.aws.ec2.NetworkInterfaceSecurityGroupAttachmentArgs;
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
///         final var instance = Ec2Functions.getInstance(GetInstanceArgs.builder()
///             .instanceId("i-1234567890abcdef0")
///             .build());
///
///         var sg = new SecurityGroup("sg", SecurityGroupArgs.builder()
///             .tags(Map.of("type", "test-security-group"))
///             .build());
///
///         var sgAttachment = new NetworkInterfaceSecurityGroupAttachment("sgAttachment", NetworkInterfaceSecurityGroupAttachmentArgs.builder()
///             .securityGroupId(sg.id())
///             .networkInterfaceId(instance.networkInterfaceId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   sg:
///     type: aws:ec2:SecurityGroup
///     properties:
///       tags:
///         type: test-security-group
///   sgAttachment:
///     type: aws:ec2:NetworkInterfaceSecurityGroupAttachment
///     name: sg_attachment
///     properties:
///       securityGroupId: ${sg.id}
///       networkInterfaceId: ${instance.networkInterfaceId}
/// variables:
///   instance:
///     fn::invoke:
///       function: aws:ec2:getInstance
///       arguments:
///         instanceId: i-1234567890abcdef0
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Network Interface Security Group attachments using the associated network interface ID and security group ID, separated by an underscore (`_`). For example:
///
/// ```sh
/// $ pulumi import aws:ec2/networkInterfaceSecurityGroupAttachment:NetworkInterfaceSecurityGroupAttachment sg_attachment eni-1234567890abcdef0_sg-1234567890abcdef0
/// ```
class NetworkInterfaceSecurityGroupAttachment extends pulumi.CustomResource {
  /// The ID of the network interface to attach to.
  late final pulumi.Output<String> networkInterfaceId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// The ID of the security group.
  late final pulumi.Output<String> securityGroupId;

  /// Creates a new [NetworkInterfaceSecurityGroupAttachment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [NetworkInterfaceSecurityGroupAttachment]. {@macro pulumi_ec2_network_interface_security_group_attachment_network_interface_security_group_attachment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  NetworkInterfaceSecurityGroupAttachment(
    String name, {
    NetworkInterfaceSecurityGroupAttachmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/networkInterfaceSecurityGroupAttachment:NetworkInterfaceSecurityGroupAttachment',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
  }

  /// Gets an existing [NetworkInterfaceSecurityGroupAttachment] resource's state with the given [name] and [id].
  static NetworkInterfaceSecurityGroupAttachment get(
    String name,
    pulumi.Input<String> id, {
    NetworkInterfaceSecurityGroupAttachmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return NetworkInterfaceSecurityGroupAttachment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  NetworkInterfaceSecurityGroupAttachment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/networkInterfaceSecurityGroupAttachment:NetworkInterfaceSecurityGroupAttachment',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
  }

  /// Creates a typed reference to an existing [NetworkInterfaceSecurityGroupAttachment] resource.
  NetworkInterfaceSecurityGroupAttachment.reference(String urn)
    : super(
        'aws:ec2/networkInterfaceSecurityGroupAttachment:NetworkInterfaceSecurityGroupAttachment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    region = registerOutput<String>('region');
    securityGroupId = registerOutput<String>('securityGroupId');
  }
}
