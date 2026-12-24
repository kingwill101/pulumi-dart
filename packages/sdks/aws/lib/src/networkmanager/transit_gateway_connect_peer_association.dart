import 'package:pulumi/pulumi.dart' as pulumi;

import 'transit_gateway_connect_peer_association_args.dart';
import 'transit_gateway_connect_peer_association_state.dart';

/// Manages a Network Manager transit gateway Connect peer association. Associates a transit gateway Connect peer with a device, and optionally, with a link. If you specify a link, it must be associated with the specified device.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.networkmanager.TransitGatewayConnectPeerAssociation("example", {
///     globalNetworkId: exampleAwsNetworkmanagerGlobalNetwork.id,
///     deviceId: exampleAwsNetworkmanagerDevice.id,
///     transitGatewayConnectPeerArn: exampleAwsEc2TransitGatewayConnectPeer.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.networkmanager.TransitGatewayConnectPeerAssociation("example",
///     global_network_id=example_aws_networkmanager_global_network["id"],
///     device_id=example_aws_networkmanager_device["id"],
///     transit_gateway_connect_peer_arn=example_aws_ec2_transit_gateway_connect_peer["arn"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.NetworkManager.TransitGatewayConnectPeerAssociation("example", new()
///     {
///         GlobalNetworkId = exampleAwsNetworkmanagerGlobalNetwork.Id,
///         DeviceId = exampleAwsNetworkmanagerDevice.Id,
///         TransitGatewayConnectPeerArn = exampleAwsEc2TransitGatewayConnectPeer.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/networkmanager"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := networkmanager.NewTransitGatewayConnectPeerAssociation(ctx, "example", &networkmanager.TransitGatewayConnectPeerAssociationArgs{
/// 			GlobalNetworkId:              pulumi.Any(exampleAwsNetworkmanagerGlobalNetwork.Id),
/// 			DeviceId:                     pulumi.Any(exampleAwsNetworkmanagerDevice.Id),
/// 			TransitGatewayConnectPeerArn: pulumi.Any(exampleAwsEc2TransitGatewayConnectPeer.Arn),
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
/// resource "aws_networkmanager_transit_gateway_connect_peer_association" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   global_network_id                = exampleAwsNetworkmanagerGlobalNetwork.id
///   device_id                        = exampleAwsNetworkmanagerDevice.id
///   transit_gateway_connect_peer_arn = exampleAwsEc2TransitGatewayConnectPeer.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.networkmanager.TransitGatewayConnectPeerAssociation;
/// import com.pulumi.aws.networkmanager.TransitGatewayConnectPeerAssociationArgs;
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
///         var example = new TransitGatewayConnectPeerAssociation("example", TransitGatewayConnectPeerAssociationArgs.builder()
///             .globalNetworkId(exampleAwsNetworkmanagerGlobalNetwork.get("id"))
///             .deviceId(exampleAwsNetworkmanagerDevice.get("id"))
///             .transitGatewayConnectPeerArn(exampleAwsEc2TransitGatewayConnectPeer.get("arn"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:networkmanager:TransitGatewayConnectPeerAssociation
///     properties:
///       globalNetworkId: ${exampleAwsNetworkmanagerGlobalNetwork.id}
///       deviceId: ${exampleAwsNetworkmanagerDevice.id}
///       transitGatewayConnectPeerArn: ${exampleAwsEc2TransitGatewayConnectPeer.arn}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.networkmanager.TransitGatewayConnectPeerAssociation` using the global network ID and Connect peer ARN. For example:
///
/// ```sh
/// $ pulumi import aws:networkmanager/transitGatewayConnectPeerAssociation:TransitGatewayConnectPeerAssociation example global-network-0d47f6t230mz46dy4,arn:aws:ec2:us-west-2:123456789012:transit-gateway-connect-peer/tgw-connect-peer-12345678
/// ```
class TransitGatewayConnectPeerAssociation extends pulumi.CustomResource {
  /// ID of the device.
  late final pulumi.Output<String> deviceId;

  /// ID of the global network.
  late final pulumi.Output<String> globalNetworkId;

  /// ID of the link.
  late final pulumi.Output<String?> linkId;

  /// ARN of the Connect peer.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> transitGatewayConnectPeerArn;

  /// Creates a new [TransitGatewayConnectPeerAssociation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TransitGatewayConnectPeerAssociation]. {@macro pulumi_networkmanager_transit_gateway_connect_peer_association_transit_gateway_connect_peer_association_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TransitGatewayConnectPeerAssociation(
    String name, {
    TransitGatewayConnectPeerAssociationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:networkmanager/transitGatewayConnectPeerAssociation:TransitGatewayConnectPeerAssociation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    deviceId = registerOutput<String>('deviceId');
    globalNetworkId = registerOutput<String>('globalNetworkId');
    linkId = registerOutput<String?>('linkId');
    transitGatewayConnectPeerArn = registerOutput<String>(
      'transitGatewayConnectPeerArn',
    );
  }

  /// Gets an existing [TransitGatewayConnectPeerAssociation] resource's state with the given [name] and [id].
  static TransitGatewayConnectPeerAssociation get(
    String name,
    pulumi.Input<String> id, {
    TransitGatewayConnectPeerAssociationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return TransitGatewayConnectPeerAssociation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  TransitGatewayConnectPeerAssociation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:networkmanager/transitGatewayConnectPeerAssociation:TransitGatewayConnectPeerAssociation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    deviceId = registerOutput<String>('deviceId');
    globalNetworkId = registerOutput<String>('globalNetworkId');
    linkId = registerOutput<String?>('linkId');
    transitGatewayConnectPeerArn = registerOutput<String>(
      'transitGatewayConnectPeerArn',
    );
  }

  /// Creates a typed reference to an existing [TransitGatewayConnectPeerAssociation] resource.
  TransitGatewayConnectPeerAssociation.reference(String urn)
    : super(
        'aws:networkmanager/transitGatewayConnectPeerAssociation:TransitGatewayConnectPeerAssociation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    deviceId = registerOutput<String>('deviceId');
    globalNetworkId = registerOutput<String>('globalNetworkId');
    linkId = registerOutput<String?>('linkId');
    transitGatewayConnectPeerArn = registerOutput<String>(
      'transitGatewayConnectPeerArn',
    );
  }
}
