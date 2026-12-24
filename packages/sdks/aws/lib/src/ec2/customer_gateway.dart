import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_gateway_args.dart';
import 'customer_gateway_state.dart';

/// Provides a customer gateway inside a VPC. These objects can be connected to VPN gateways via VPN connections, and allow you to establish tunnels between your network and the VPC.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const main = new aws.ec2.CustomerGateway("main", {
///     bgpAsn: "65000",
///     ipAddress: "172.83.124.10",
///     type: "ipsec.1",
///     tags: {
///         Name: "main-customer-gateway",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// main = aws.ec2.CustomerGateway("main",
///     bgp_asn="65000",
///     ip_address="172.83.124.10",
///     type="ipsec.1",
///     tags={
///         "Name": "main-customer-gateway",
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
///     var main = new Aws.Ec2.CustomerGateway("main", new()
///     {
///         BgpAsn = "65000",
///         IpAddress = "172.83.124.10",
///         Type = "ipsec.1",
///         Tags =
///         {
///             { "Name", "main-customer-gateway" },
///         },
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
/// 		_, err := ec2.NewCustomerGateway(ctx, "main", &ec2.CustomerGatewayArgs{
/// 			BgpAsn:    pulumi.String("65000"),
/// 			IpAddress: pulumi.String("172.83.124.10"),
/// 			Type:      pulumi.String("ipsec.1"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("main-customer-gateway"),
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
/// resource "aws_ec2_customer_gateway" "main" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bgp_asn    = 65000
///   ip_address = "172.83.124.10"
///   type       = "ipsec.1"
///   tags = {
///     "Name" = "main-customer-gateway"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.CustomerGateway;
/// import com.pulumi.aws.ec2.CustomerGatewayArgs;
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
///         var main = new CustomerGateway("main", CustomerGatewayArgs.builder()
///             .bgpAsn("65000")
///             .ipAddress("172.83.124.10")
///             .type("ipsec.1")
///             .tags(Map.of("Name", "main-customer-gateway"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   main:
///     type: aws:ec2:CustomerGateway
///     properties:
///       bgpAsn: 65000
///       ipAddress: 172.83.124.10
///       type: ipsec.1
///       tags:
///         Name: main-customer-gateway
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Customer Gateways using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/customerGateway:CustomerGateway main cgw-b4dc3961
/// ```
class CustomerGateway extends pulumi.CustomResource {
  /// The ARN of the customer gateway.
  late final pulumi.Output<String> arn;

  /// The gateway's Border Gateway Protocol (BGP) Autonomous System Number (ASN). Valid values are from  `1` to `2147483647`. Conflicts with `bgpAsnExtended`.
  late final pulumi.Output<String?> bgpAsn;

  /// The gateway's Border Gateway Protocol (BGP) Autonomous System Number (ASN). Valid values are from  `2147483648` to `4294967295` Conflicts with `bgpAsn`.
  late final pulumi.Output<String?> bgpAsnExtended;

  /// ARN for the customer gateway certificate.
  late final pulumi.Output<String?> certificateArn;

  /// A name for the customer gateway device.
  late final pulumi.Output<String?> deviceName;

  /// The IPv4 address for the customer gateway device's outside interface.
  late final pulumi.Output<String?> ipAddress;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Tags to apply to the gateway. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// The type of customer gateway. The only type AWS
  /// supports at this time is "ipsec.1".
  late final pulumi.Output<String> type;

  /// Creates a new [CustomerGateway].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CustomerGateway]. {@macro pulumi_ec2_customer_gateway_customer_gateway_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CustomerGateway(
    String name, {
    CustomerGatewayArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/customerGateway:CustomerGateway',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    bgpAsn = registerOutput<String?>('bgpAsn');
    bgpAsnExtended = registerOutput<String?>('bgpAsnExtended');
    certificateArn = registerOutput<String?>('certificateArn');
    deviceName = registerOutput<String?>('deviceName');
    ipAddress = registerOutput<String?>('ipAddress');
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
    type = registerOutput<String>('type');
  }

  /// Gets an existing [CustomerGateway] resource's state with the given [name] and [id].
  static CustomerGateway get(
    String name,
    pulumi.Input<String> id, {
    CustomerGatewayState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CustomerGateway._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CustomerGateway._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/customerGateway:CustomerGateway',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    bgpAsn = registerOutput<String?>('bgpAsn');
    bgpAsnExtended = registerOutput<String?>('bgpAsnExtended');
    certificateArn = registerOutput<String?>('certificateArn');
    deviceName = registerOutput<String?>('deviceName');
    ipAddress = registerOutput<String?>('ipAddress');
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
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [CustomerGateway] resource.
  CustomerGateway.reference(String urn)
    : super(
        'aws:ec2/customerGateway:CustomerGateway',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    bgpAsn = registerOutput<String?>('bgpAsn');
    bgpAsnExtended = registerOutput<String?>('bgpAsnExtended');
    certificateArn = registerOutput<String?>('certificateArn');
    deviceName = registerOutput<String?>('deviceName');
    ipAddress = registerOutput<String?>('ipAddress');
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
    type = registerOutput<String>('type');
  }
}
