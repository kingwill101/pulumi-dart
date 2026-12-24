import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_attachment_accepter_args.dart';
import 'peering_attachment_accepter_state.dart';

/// Manages the accepter's side of an EC2 Transit Gateway Peering Attachment.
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
/// const example = new aws.ec2transitgateway.PeeringAttachmentAccepter("example", {
///     transitGatewayAttachmentId: exampleAwsEc2TransitGatewayPeeringAttachment.id,
///     tags: {
///         Name: "Example cross-account attachment",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2transitgateway.PeeringAttachmentAccepter("example",
///     transit_gateway_attachment_id=example_aws_ec2_transit_gateway_peering_attachment["id"],
///     tags={
///         "Name": "Example cross-account attachment",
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
///     var example = new Aws.Ec2TransitGateway.PeeringAttachmentAccepter("example", new()
///     {
///         TransitGatewayAttachmentId = exampleAwsEc2TransitGatewayPeeringAttachment.Id,
///         Tags =
///         {
///             { "Name", "Example cross-account attachment" },
///         },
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
/// 		_, err := ec2transitgateway.NewPeeringAttachmentAccepter(ctx, "example", &ec2transitgateway.PeeringAttachmentAccepterArgs{
/// 			TransitGatewayAttachmentId: pulumi.Any(exampleAwsEc2TransitGatewayPeeringAttachment.Id),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Example cross-account attachment"),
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
/// resource "aws_ec2transitgateway_peering_attachment_accepter" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   transit_gateway_attachment_id = exampleAwsEc2TransitGatewayPeeringAttachment.id
///   tags = {
///     "Name" = "Example cross-account attachment"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachmentAccepter;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachmentAccepterArgs;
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
///         var example = new PeeringAttachmentAccepter("example", PeeringAttachmentAccepterArgs.builder()
///             .transitGatewayAttachmentId(exampleAwsEc2TransitGatewayPeeringAttachment.get("id"))
///             .tags(Map.of("Name", "Example cross-account attachment"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2transitgateway:PeeringAttachmentAccepter
///     properties:
///       transitGatewayAttachmentId: ${exampleAwsEc2TransitGatewayPeeringAttachment.id}
///       tags:
///         Name: Example cross-account attachment
/// ```
///
///
/// ### Cross-Account Usage
///
/// This example creates a Transit Gateway in each of two AWS accounts and Regions, requests a peering attachment from the second account, and accepts it in the first account. The accepter must be created in the account and Region of the peer Transit Gateway. Peering attachments must be accepted even when both Transit Gateways are in the same account.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const accepter = aws.getRegion({});
/// // Accepter's side: create the peer Transit Gateway.
/// const accepterTransitGateway = new aws.ec2transitgateway.TransitGateway("accepter", {tags: {
///     Name: "Accepter TGW",
/// }});
/// // Requester's side: create the local Transit Gateway and request the peering attachment.
/// const requester = new aws.ec2transitgateway.TransitGateway("requester", {tags: {
///     Name: "Requester TGW",
/// }});
/// const example = new aws.ec2transitgateway.PeeringAttachment("example", {
///     peerAccountId: accepterTransitGateway.ownerId,
///     peerRegion: accepter.then(accepter => accepter.region),
///     peerTransitGatewayId: accepterTransitGateway.id,
///     transitGatewayId: requester.id,
///     tags: {
///         Name: "Example cross-account attachment",
///         Side: "Requester",
///     },
/// });
/// // Accepter's side: accept the peering attachment.
/// const examplePeeringAttachmentAccepter = new aws.ec2transitgateway.PeeringAttachmentAccepter("example", {
///     transitGatewayAttachmentId: example.id,
///     tags: {
///         Name: "Example cross-account attachment",
///         Side: "Accepter",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// accepter = aws.get_region()
/// # Accepter's side: create the peer Transit Gateway.
/// accepter_transit_gateway = aws.ec2transitgateway.TransitGateway("accepter", tags={
///     "Name": "Accepter TGW",
/// })
/// # Requester's side: create the local Transit Gateway and request the peering attachment.
/// requester = aws.ec2transitgateway.TransitGateway("requester", tags={
///     "Name": "Requester TGW",
/// })
/// example = aws.ec2transitgateway.PeeringAttachment("example",
///     peer_account_id=accepter_transit_gateway.owner_id,
///     peer_region=accepter.region,
///     peer_transit_gateway_id=accepter_transit_gateway.id,
///     transit_gateway_id=requester.id,
///     tags={
///         "Name": "Example cross-account attachment",
///         "Side": "Requester",
///     })
/// # Accepter's side: accept the peering attachment.
/// example_peering_attachment_accepter = aws.ec2transitgateway.PeeringAttachmentAccepter("example",
///     transit_gateway_attachment_id=example.id,
///     tags={
///         "Name": "Example cross-account attachment",
///         "Side": "Accepter",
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
///     var accepter = Aws.GetRegion.Invoke();
///
///     // Accepter's side: create the peer Transit Gateway.
///     var accepterTransitGateway = new Aws.Ec2TransitGateway.TransitGateway("accepter", new()
///     {
///         Tags =
///         {
///             { "Name", "Accepter TGW" },
///         },
///     });
///
///     // Requester's side: create the local Transit Gateway and request the peering attachment.
///     var requester = new Aws.Ec2TransitGateway.TransitGateway("requester", new()
///     {
///         Tags =
///         {
///             { "Name", "Requester TGW" },
///         },
///     });
///
///     var example = new Aws.Ec2TransitGateway.PeeringAttachment("example", new()
///     {
///         PeerAccountId = accepterTransitGateway.OwnerId,
///         PeerRegion = accepter.Apply(getRegionResult => getRegionResult.Region),
///         PeerTransitGatewayId = accepterTransitGateway.Id,
///         TransitGatewayId = requester.Id,
///         Tags =
///         {
///             { "Name", "Example cross-account attachment" },
///             { "Side", "Requester" },
///         },
///     });
///
///     // Accepter's side: accept the peering attachment.
///     var examplePeeringAttachmentAccepter = new Aws.Ec2TransitGateway.PeeringAttachmentAccepter("example", new()
///     {
///         TransitGatewayAttachmentId = example.Id,
///         Tags =
///         {
///             { "Name", "Example cross-account attachment" },
///             { "Side", "Accepter" },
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
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2transitgateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		accepter, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Accepter's side: create the peer Transit Gateway.
/// 		accepterTransitGateway, err := ec2transitgateway.NewTransitGateway(ctx, "accepter", &ec2transitgateway.TransitGatewayArgs{
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Accepter TGW"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Requester's side: create the local Transit Gateway and request the peering attachment.
/// 		requester, err := ec2transitgateway.NewTransitGateway(ctx, "requester", &ec2transitgateway.TransitGatewayArgs{
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Requester TGW"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example, err := ec2transitgateway.NewPeeringAttachment(ctx, "example", &ec2transitgateway.PeeringAttachmentArgs{
/// 			PeerAccountId:        accepterTransitGateway.OwnerId,
/// 			PeerRegion:           pulumi.String(accepter.Region),
/// 			PeerTransitGatewayId: accepterTransitGateway.ID(),
/// 			TransitGatewayId:     requester.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Example cross-account attachment"),
/// 				"Side": pulumi.String("Requester"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Accepter's side: accept the peering attachment.
/// 		_, err = ec2transitgateway.NewPeeringAttachmentAccepter(ctx, "example", &ec2transitgateway.PeeringAttachmentAccepterArgs{
/// 			TransitGatewayAttachmentId: example.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Example cross-account attachment"),
/// 				"Side": pulumi.String("Accepter"),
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
/// data "aws_region" "accepter" {
/// }
///
/// # Accepter's side: create the peer Transit Gateway.
/// resource "aws_ec2transitgateway_transit_gateway" "accepter" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "Name" = "Accepter TGW"
///   }
/// }
/// # Requester's side: create the local Transit Gateway and request the peering attachment.
/// resource "aws_ec2transitgateway_transit_gateway" "requester" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "Name" = "Requester TGW"
///   }
/// }
/// resource "aws_ec2transitgateway_peering_attachment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   peer_account_id         = aws_ec2transitgateway_transit_gateway.accepter.owner_id
///   peer_region             = data.aws_region.accepter.region
///   peer_transit_gateway_id = aws_ec2transitgateway_transit_gateway.accepter.id
///   transit_gateway_id      = aws_ec2transitgateway_transit_gateway.requester.id
///   tags = {
///     "Name" = "Example cross-account attachment"
///     "Side" = "Requester"
///   }
/// }
/// # Accepter's side: accept the peering attachment.
/// resource "aws_ec2transitgateway_peering_attachment_accepter" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   transit_gateway_attachment_id = aws_ec2transitgateway_peering_attachment.example.id
///   tags = {
///     "Name" = "Example cross-account attachment"
///     "Side" = "Accepter"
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
/// import com.pulumi.aws.ec2transitgateway.TransitGateway;
/// import com.pulumi.aws.ec2transitgateway.TransitGatewayArgs;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachment;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachmentArgs;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachmentAccepter;
/// import com.pulumi.aws.ec2transitgateway.PeeringAttachmentAccepterArgs;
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
///         final var accepter = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         // Accepter's side: create the peer Transit Gateway.
///         var accepterTransitGateway = new TransitGateway("accepterTransitGateway", TransitGatewayArgs.builder()
///             .tags(Map.of("Name", "Accepter TGW"))
///             .build());
///
///         // Requester's side: create the local Transit Gateway and request the peering attachment.
///         var requester = new TransitGateway("requester", TransitGatewayArgs.builder()
///             .tags(Map.of("Name", "Requester TGW"))
///             .build());
///
///         var example = new PeeringAttachment("example", PeeringAttachmentArgs.builder()
///             .peerAccountId(accepterTransitGateway.ownerId())
///             .peerRegion(accepter.region())
///             .peerTransitGatewayId(accepterTransitGateway.id())
///             .transitGatewayId(requester.id())
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "Example cross-account attachment"),
///                 Map.entry("Side", "Requester")
///             ))
///             .build());
///
///         // Accepter's side: accept the peering attachment.
///         var examplePeeringAttachmentAccepter = new PeeringAttachmentAccepter("examplePeeringAttachmentAccepter", PeeringAttachmentAccepterArgs.builder()
///             .transitGatewayAttachmentId(example.id())
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "Example cross-account attachment"),
///                 Map.entry("Side", "Accepter")
///             ))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   # Accepter's side: create the peer Transit Gateway.
///   accepterTransitGateway:
///     type: aws:ec2transitgateway:TransitGateway
///     name: accepter
///     properties:
///       tags:
///         Name: Accepter TGW
///   # Requester's side: create the local Transit Gateway and request the peering attachment.
///   requester:
///     type: aws:ec2transitgateway:TransitGateway
///     properties:
///       tags:
///         Name: Requester TGW
///   example:
///     type: aws:ec2transitgateway:PeeringAttachment
///     properties:
///       peerAccountId: ${accepterTransitGateway.ownerId}
///       peerRegion: ${accepter.region}
///       peerTransitGatewayId: ${accepterTransitGateway.id}
///       transitGatewayId: ${requester.id}
///       tags:
///         Name: Example cross-account attachment
///         Side: Requester
///   # Accepter's side: accept the peering attachment.
///   examplePeeringAttachmentAccepter:
///     type: aws:ec2transitgateway:PeeringAttachmentAccepter
///     name: example
///     properties:
///       transitGatewayAttachmentId: ${example.id}
///       tags:
///         Name: Example cross-account attachment
///         Side: Accepter
/// variables:
///   accepter:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.ec2transitgateway.PeeringAttachmentAccepter` using the EC2 Transit Gateway Attachment identifier. For example:
///
/// ```sh
/// $ pulumi import aws:ec2transitgateway/peeringAttachmentAccepter:PeeringAttachmentAccepter example tgw-attach-12345678
/// ```
class PeeringAttachmentAccepter extends pulumi.CustomResource {
  /// Identifier of the AWS account that owns the EC2 TGW peering.
  late final pulumi.Output<String> peerAccountId;
  late final pulumi.Output<String> peerRegion;

  /// Identifier of EC2 Transit Gateway to peer with.
  late final pulumi.Output<String> peerTransitGatewayId;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Key-value tags for the EC2 Transit Gateway Peering Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// The ID of the EC2 Transit Gateway Peering Attachment to manage.
  late final pulumi.Output<String> transitGatewayAttachmentId;

  /// Identifier of EC2 Transit Gateway.
  late final pulumi.Output<String> transitGatewayId;

  /// Creates a new [PeeringAttachmentAccepter].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PeeringAttachmentAccepter]. {@macro pulumi_ec2transitgateway_peering_attachment_accepter_peering_attachment_accepter_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PeeringAttachmentAccepter(
    String name, {
    PeeringAttachmentAccepterArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/peeringAttachmentAccepter:PeeringAttachmentAccepter',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }

  /// Gets an existing [PeeringAttachmentAccepter] resource's state with the given [name] and [id].
  static PeeringAttachmentAccepter get(
    String name,
    pulumi.Input<String> id, {
    PeeringAttachmentAccepterState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PeeringAttachmentAccepter._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PeeringAttachmentAccepter._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2transitgateway/peeringAttachmentAccepter:PeeringAttachmentAccepter',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }

  /// Creates a typed reference to an existing [PeeringAttachmentAccepter] resource.
  PeeringAttachmentAccepter.reference(String urn)
    : super(
        'aws:ec2transitgateway/peeringAttachmentAccepter:PeeringAttachmentAccepter',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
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
    transitGatewayAttachmentId = registerOutput<String>(
      'transitGatewayAttachmentId',
    );
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }
}
