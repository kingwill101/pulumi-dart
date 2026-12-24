import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_args.dart';
import 'connect_state.dart';

/// Manages an EC2 Transit Gateway Connect.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2transitgateway.VpcAttachment("example", {
///     subnetIds: [exampleAwsSubnet.id],
///     transitGatewayId: exampleAwsEc2TransitGateway.id,
///     vpcId: exampleAwsVpc.id,
/// });
/// const attachment = new aws.ec2transitgateway.Connect("attachment", {
///     transportAttachmentId: example.id,
///     transitGatewayId: exampleAwsEc2TransitGateway.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2transitgateway.VpcAttachment("example",
///     subnet_ids=[example_aws_subnet["id"]],
///     transit_gateway_id=example_aws_ec2_transit_gateway["id"],
///     vpc_id=example_aws_vpc["id"])
/// attachment = aws.ec2transitgateway.Connect("attachment",
///     transport_attachment_id=example.id,
///     transit_gateway_id=example_aws_ec2_transit_gateway["id"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2TransitGateway.VpcAttachment("example", new()
///     {
///         SubnetIds = new[]
///         {
///             exampleAwsSubnet.Id,
///         },
///         TransitGatewayId = exampleAwsEc2TransitGateway.Id,
///         VpcId = exampleAwsVpc.Id,
///     });
///
///     var attachment = new Aws.Ec2TransitGateway.Connect("attachment", new()
///     {
///         TransportAttachmentId = example.Id,
///         TransitGatewayId = exampleAwsEc2TransitGateway.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2transitgateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := ec2transitgateway.NewVpcAttachment(ctx, "example", &ec2transitgateway.VpcAttachmentArgs{
/// 			SubnetIds: pulumi.StringArray{
/// 				exampleAwsSubnet.Id,
/// 			},
/// 			TransitGatewayId: pulumi.Any(exampleAwsEc2TransitGateway.Id),
/// 			VpcId:            pulumi.Any(exampleAwsVpc.Id),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2transitgateway.NewConnect(ctx, "attachment", &ec2transitgateway.ConnectArgs{
/// 			TransportAttachmentId: example.ID(),
/// 			TransitGatewayId:      pulumi.Any(exampleAwsEc2TransitGateway.Id),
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
/// resource "aws_ec2transitgateway_vpc_attachment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   subnet_ids         = [exampleAwsSubnet.id]
///   transit_gateway_id = exampleAwsEc2TransitGateway.id
///   vpc_id             = exampleAwsVpc.id
/// }
/// resource "aws_ec2transitgateway_connect" "attachment" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   transport_attachment_id = aws_ec2transitgateway_vpc_attachment.example.id
///   transit_gateway_id      = exampleAwsEc2TransitGateway.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachment;
/// import com.pulumi.aws.ec2transitgateway.VpcAttachmentArgs;
/// import com.pulumi.aws.ec2transitgateway.Connect;
/// import com.pulumi.aws.ec2transitgateway.ConnectArgs;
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
///         var example = new VpcAttachment("example", VpcAttachmentArgs.builder()
///             .subnetIds(exampleAwsSubnet.get("id"))
///             .transitGatewayId(exampleAwsEc2TransitGateway.get("id"))
///             .vpcId(exampleAwsVpc.get("id"))
///             .build());
///
///         var attachment = new Connect("attachment", ConnectArgs.builder()
///             .transportAttachmentId(example.id())
///             .transitGatewayId(exampleAwsEc2TransitGateway.get("id"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2transitgateway:VpcAttachment
///     properties:
///       subnetIds:
///         - ${exampleAwsSubnet.id}
///       transitGatewayId: ${exampleAwsEc2TransitGateway.id}
///       vpcId: ${exampleAwsVpc.id}
///   attachment:
///     type: aws:ec2transitgateway:Connect
///     properties:
///       transportAttachmentId: ${example.id}
///       transitGatewayId: ${exampleAwsEc2TransitGateway.id}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.ec2transitgateway.Connect` using the EC2 Transit Gateway Connect identifier. For example:
///
/// ```sh
/// $ pulumi import aws:ec2transitgateway/connect:Connect example tgw-attach-12345678
/// ```
class Connect extends pulumi.CustomResource {
  /// The tunnel protocol. Valid values: `gre`. Default is `gre`.
  late final pulumi.Output<String?> protocol;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Key-value tags for the EC2 Transit Gateway Connect. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Boolean whether the Connect should be associated with the EC2 Transit Gateway association default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`.
  late final pulumi.Output<bool?> transitGatewayDefaultRouteTableAssociation;

  /// Boolean whether the Connect should propagate routes with the EC2 Transit Gateway propagation default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`.
  late final pulumi.Output<bool?> transitGatewayDefaultRouteTablePropagation;

  /// Identifier of EC2 Transit Gateway.
  late final pulumi.Output<String> transitGatewayId;

  /// The underlying VPC attachment
  late final pulumi.Output<String> transportAttachmentId;

  /// Creates a new [Connect].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Connect]. {@macro pulumi_ec2transitgateway_connect_connect_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Connect(
    String name, {
    ConnectArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/connect:Connect',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    protocol = registerOutput<String?>('protocol');
    region = registerOutput<String>('region');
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
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    transportAttachmentId = registerOutput<String>('transportAttachmentId');
  }

  /// Gets an existing [Connect] resource's state with the given [name] and [id].
  static Connect get(
    String name,
    pulumi.Input<String> id, {
    ConnectState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Connect._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Connect._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/connect:Connect',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    protocol = registerOutput<String?>('protocol');
    region = registerOutput<String>('region');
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
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    transportAttachmentId = registerOutput<String>('transportAttachmentId');
  }

  /// Creates a typed reference to an existing [Connect] resource.
  Connect.reference(String urn)
    : super(
        'aws:ec2transitgateway/connect:Connect',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    protocol = registerOutput<String?>('protocol');
    region = registerOutput<String>('region');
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
    transitGatewayDefaultRouteTableAssociation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTableAssociation',
    );
    transitGatewayDefaultRouteTablePropagation = registerOutput<bool?>(
      'transitGatewayDefaultRouteTablePropagation',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
    transportAttachmentId = registerOutput<String>('transportAttachmentId');
  }
}
