import 'package:pulumi/pulumi.dart' as pulumi;
import 'peering_attachment_args.dart';
import 'peering_attachment_options.dart';
import 'peering_attachment_state.dart';

/// Manages an EC2 Transit Gateway Peering Attachment.
/// For examples of custom route table association and propagation, see the [EC2 Transit Gateway Networking Examples Guide](https://docs.aws.amazon.com/vpc/latest/tgw/TGW_Scenarios.html).
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const peer = aws.getRegion({});
/// const local = new aws.ec2transitgateway.TransitGateway("local", {tags: {
///     Name: "Local TGW",
/// }});
/// const peerTransitGateway = new aws.ec2transitgateway.TransitGateway("peer", {tags: {
///     Name: "Peer TGW",
/// }});
/// const example = new aws.ec2transitgateway.PeeringAttachment("example", {
///     peerAccountId: peerTransitGateway.ownerId,
///     peerRegion: peer.then(peer => peer.region),
///     peerTransitGatewayId: peerTransitGateway.id,
///     transitGatewayId: local.id,
///     tags: {
///         Name: "TGW Peering Requestor",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// peer = aws.get_region()
/// local = aws.ec2transitgateway.TransitGateway("local", tags={
///     "Name": "Local TGW",
/// })
/// peer_transit_gateway = aws.ec2transitgateway.TransitGateway("peer", tags={
///     "Name": "Peer TGW",
/// })
/// example = aws.ec2transitgateway.PeeringAttachment("example",
///     peer_account_id=peer_transit_gateway.owner_id,
///     peer_region=peer.region,
///     peer_transit_gateway_id=peer_transit_gateway.id,
///     transit_gateway_id=local.id,
///     tags={
///         "Name": "TGW Peering Requestor",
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
///     var peer = Aws.GetRegion.Invoke();
///
///     var local = new Aws.Ec2TransitGateway.TransitGateway("local", new()
///     {
///         Tags =
///         {
///             { "Name", "Local TGW" },
///         },
///     });
///
///     var peerTransitGateway = new Aws.Ec2TransitGateway.TransitGateway("peer", new()
///     {
///         Tags =
///         {
///             { "Name", "Peer TGW" },
///         },
///     });
///
///     var example = new Aws.Ec2TransitGateway.PeeringAttachment("example", new()
///     {
///         PeerAccountId = peerTransitGateway.OwnerId,
///         PeerRegion = peer.Apply(getRegionResult => getRegionResult.Region),
///         PeerTransitGatewayId = peerTransitGateway.Id,
///         TransitGatewayId = local.Id,
///         Tags =
///         {
///             { "Name", "TGW Peering Requestor" },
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
/// 		peer, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		local, err := ec2transitgateway.NewTransitGateway(ctx, "local", &ec2transitgateway.TransitGatewayArgs{
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Local TGW"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		peerTransitGateway, err := ec2transitgateway.NewTransitGateway(ctx, "peer", &ec2transitgateway.TransitGatewayArgs{
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("Peer TGW"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2transitgateway.NewPeeringAttachment(ctx, "example", &ec2transitgateway.PeeringAttachmentArgs{
/// 			PeerAccountId:        peerTransitGateway.OwnerId,
/// 			PeerRegion:           pulumi.String(peer.Region),
/// 			PeerTransitGatewayId: peerTransitGateway.ID(),
/// 			TransitGatewayId:     local.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("TGW Peering Requestor"),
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
/// data "aws_region" "peer" {
/// }
///
/// resource "aws_ec2transitgateway_transit_gateway" "local" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "Name" = "Local TGW"
///   }
/// }
/// resource "aws_ec2transitgateway_transit_gateway" "peer" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tags = {
///     "Name" = "Peer TGW"
///   }
/// }
/// resource "aws_ec2transitgateway_peering_attachment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   peer_account_id         = aws_ec2transitgateway_transit_gateway.peer.owner_id
///   peer_region             = data.aws_region.peer.region
///   peer_transit_gateway_id = aws_ec2transitgateway_transit_gateway.peer.id
///   transit_gateway_id      = aws_ec2transitgateway_transit_gateway.local.id
///   tags = {
///     "Name" = "TGW Peering Requestor"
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
///         final var peer = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         var local = new TransitGateway("local", TransitGatewayArgs.builder()
///             .tags(Map.of("Name", "Local TGW"))
///             .build());
///
///         var peerTransitGateway = new TransitGateway("peerTransitGateway", TransitGatewayArgs.builder()
///             .tags(Map.of("Name", "Peer TGW"))
///             .build());
///
///         var example = new PeeringAttachment("example", PeeringAttachmentArgs.builder()
///             .peerAccountId(peerTransitGateway.ownerId())
///             .peerRegion(peer.region())
///             .peerTransitGatewayId(peerTransitGateway.id())
///             .transitGatewayId(local.id())
///             .tags(Map.of("Name", "TGW Peering Requestor"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   local:
///     type: aws:ec2transitgateway:TransitGateway
///     properties:
///       tags:
///         Name: Local TGW
///   peerTransitGateway:
///     type: aws:ec2transitgateway:TransitGateway
///     name: peer
///     properties:
///       tags:
///         Name: Peer TGW
///   example:
///     type: aws:ec2transitgateway:PeeringAttachment
///     properties:
///       peerAccountId: ${peerTransitGateway.ownerId}
///       peerRegion: ${peer.region}
///       peerTransitGatewayId: ${peerTransitGateway.id}
///       transitGatewayId: ${local.id}
///       tags:
///         Name: TGW Peering Requestor
/// variables:
///   peer:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
/// ```
///
///
/// The peering attachment must be accepted in the account and Region of the peer Transit Gateway, even when both Transit Gateways are in the same account. For an example of how to request a peering attachment from one AWS account and accept it in a second AWS account, see the `aws.ec2transitgateway.PeeringAttachmentAccepter` resource.
///
/// ## Import
///
/// Using `pulumi import`, import `aws.ec2transitgateway.PeeringAttachment` using the EC2 Transit Gateway Attachment identifier. For example:
///
/// ```sh
/// $ pulumi import aws:ec2transitgateway/peeringAttachment:PeeringAttachment example tgw-attach-12345678
/// ```
class PeeringAttachment extends pulumi.CustomResource {
  /// ARN of the attachment.
  late final pulumi.Output<String> arn;
  /// Block describing whether dynamic routing is enabled or disabled for the transit gateway peering request. If not configured, the value is populated from the API. See options below for more details!
  late final pulumi.Output<PeeringAttachmentOptions> options;
  /// Account ID of EC2 Transit Gateway to peer with. Defaults to the account ID the AWS provider is currently connected to.
  late final pulumi.Output<String> peerAccountId;
  /// Region of EC2 Transit Gateway to peer with.
  late final pulumi.Output<String> peerRegion;
  /// Identifier of EC2 Transit Gateway to peer with.
  late final pulumi.Output<String> peerTransitGatewayId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  late final pulumi.Output<String> state;
  /// Key-value tags for the EC2 Transit Gateway Peering Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// Identifier of EC2 Transit Gateway.
  late final pulumi.Output<String> transitGatewayId;

  /// Creates a new [PeeringAttachment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PeeringAttachment]. {@macro pulumi_ec2transitgateway_peering_attachment_peering_attachment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PeeringAttachment(
    String name, {
    PeeringAttachmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2transitgateway/peeringAttachment:PeeringAttachment',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    this.options = registerOutput<PeeringAttachmentOptions>('options', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return PeeringAttachmentOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }

  /// Gets an existing [PeeringAttachment] resource's state with the given [name] and [id].
  static PeeringAttachment get(
    String name,
    pulumi.Input<String> id, {
    PeeringAttachmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PeeringAttachment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PeeringAttachment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2transitgateway/peeringAttachment:PeeringAttachment',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    this.options = registerOutput<PeeringAttachmentOptions>('options', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return PeeringAttachmentOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
    region = registerOutput<String>('region');
    this.state = registerOutput<String>('state');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }

  /// Creates a typed reference to an existing [PeeringAttachment] resource.
  PeeringAttachment.reference(String urn)
    : super(
        'aws:ec2transitgateway/peeringAttachment:PeeringAttachment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    this.options = registerOutput<PeeringAttachmentOptions>('options', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return PeeringAttachmentOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    peerAccountId = registerOutput<String>('peerAccountId');
    peerRegion = registerOutput<String>('peerRegion');
    peerTransitGatewayId = registerOutput<String>('peerTransitGatewayId');
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    transitGatewayId = registerOutput<String>('transitGatewayId');
  }
}
