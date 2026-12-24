import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_service_args.dart';
import 'vpc_endpoint_service_private_dns_name_configuration.dart';
import 'vpc_endpoint_service_state.dart';

/// Provides a VPC Endpoint Service resource.
/// Service consumers can create an _Interface_ VPC Endpoint to connect to the service.
///
/// &gt; **NOTE on VPC Endpoint Services and VPC Endpoint Service Allowed Principals:** This provider provides
/// both a standalone VPC Endpoint Service Allowed Principal resource
/// and a VPC Endpoint Service resource with an `allowedPrincipals` attribute. Do not use the same principal ARN in both
/// a VPC Endpoint Service resource and a VPC Endpoint Service Allowed Principal resource. Doing so will cause a conflict
/// and will overwrite the association.
///
/// ## Example Usage
///
/// ### Network Load Balancers
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2.VpcEndpointService("example", {
///     acceptanceRequired: false,
///     networkLoadBalancerArns: [exampleAwsLb.arn],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.VpcEndpointService("example",
///     acceptance_required=False,
///     network_load_balancer_arns=[example_aws_lb["arn"]])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2.VpcEndpointService("example", new()
///     {
///         AcceptanceRequired = false,
///         NetworkLoadBalancerArns = new[]
///         {
///             exampleAwsLb.Arn,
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
/// 		_, err := ec2.NewVpcEndpointService(ctx, "example", &ec2.VpcEndpointServiceArgs{
/// 			AcceptanceRequired: pulumi.Bool(false),
/// 			NetworkLoadBalancerArns: pulumi.StringArray{
/// 				exampleAwsLb.Arn,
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
/// resource "aws_ec2_vpc_endpoint_service" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   acceptance_required        = false
///   network_load_balancer_arns = [exampleAwsLb.arn]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.VpcEndpointService;
/// import com.pulumi.aws.ec2.VpcEndpointServiceArgs;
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
///         var example = new VpcEndpointService("example", VpcEndpointServiceArgs.builder()
///             .acceptanceRequired(false)
///             .networkLoadBalancerArns(exampleAwsLb.get("arn"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:VpcEndpointService
///     properties:
///       acceptanceRequired: false
///       networkLoadBalancerArns:
///         - ${exampleAwsLb.arn}
/// ```
///
///
/// ### Gateway Load Balancers
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2.VpcEndpointService("example", {
///     acceptanceRequired: false,
///     gatewayLoadBalancerArns: [exampleAwsLb.arn],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.VpcEndpointService("example",
///     acceptance_required=False,
///     gateway_load_balancer_arns=[example_aws_lb["arn"]])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2.VpcEndpointService("example", new()
///     {
///         AcceptanceRequired = false,
///         GatewayLoadBalancerArns = new[]
///         {
///             exampleAwsLb.Arn,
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
/// 		_, err := ec2.NewVpcEndpointService(ctx, "example", &ec2.VpcEndpointServiceArgs{
/// 			AcceptanceRequired: pulumi.Bool(false),
/// 			GatewayLoadBalancerArns: pulumi.StringArray{
/// 				exampleAwsLb.Arn,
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
/// resource "aws_ec2_vpc_endpoint_service" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   acceptance_required        = false
///   gateway_load_balancer_arns = [exampleAwsLb.arn]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.VpcEndpointService;
/// import com.pulumi.aws.ec2.VpcEndpointServiceArgs;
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
///         var example = new VpcEndpointService("example", VpcEndpointServiceArgs.builder()
///             .acceptanceRequired(false)
///             .gatewayLoadBalancerArns(exampleAwsLb.get("arn"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:VpcEndpointService
///     properties:
///       acceptanceRequired: false
///       gatewayLoadBalancerArns:
///         - ${exampleAwsLb.arn}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import VPC Endpoint Services using the VPC endpoint service `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/vpcEndpointService:VpcEndpointService foo vpce-svc-0f97a19d3fa8220bc
/// ```
class VpcEndpointService extends pulumi.CustomResource {
  /// Whether or not VPC endpoint connection requests to the service must be accepted by the service owner - `true` or `false`.
  late final pulumi.Output<bool> acceptanceRequired;

  /// ARNs of one or more principals allowed to discover the endpoint service.
  late final pulumi.Output<List<String>> allowedPrincipals;

  /// ARN of the VPC endpoint service.
  late final pulumi.Output<String> arn;

  /// Set of Availability Zones in which the service is available.
  late final pulumi.Output<List<String>> availabilityZones;

  /// Set of DNS names for the service.
  late final pulumi.Output<List<String>> baseEndpointDnsNames;

  /// ARNs of one or more Gateway Load Balancers for the endpoint service.
  late final pulumi.Output<List<String>?> gatewayLoadBalancerArns;

  /// Whether or not the service manages its VPC endpoints - `true` or `false`.
  late final pulumi.Output<bool> managesVpcEndpoints;

  /// ARNs of one or more Network Load Balancers for the endpoint service.
  late final pulumi.Output<List<String>?> networkLoadBalancerArns;

  /// Private DNS name for the service.
  late final pulumi.Output<String> privateDnsName;

  /// List of objects containing information about the endpoint service private DNS name configuration.
  late final pulumi.Output<List<VpcEndpointServicePrivateDnsNameConfiguration>>
  privateDnsNameConfigurations;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Service name.
  late final pulumi.Output<String> serviceName;

  /// Service type, `Gateway` or `Interface`.
  late final pulumi.Output<String> serviceType;

  /// State of the VPC endpoint service.
  late final pulumi.Output<String> state;

  /// Supported IP address types. The possible values are `ipv4` and `ipv6`.
  late final pulumi.Output<List<String>> supportedIpAddressTypes;

  /// Set of regions from which service consumers can access the service.
  late final pulumi.Output<List<String>> supportedRegions;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [VpcEndpointService].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VpcEndpointService]. {@macro pulumi_ec2_vpc_endpoint_service_vpc_endpoint_service_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VpcEndpointService(
    String name, {
    VpcEndpointServiceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcEndpointService:VpcEndpointService',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    acceptanceRequired = registerOutput<bool>('acceptanceRequired');
    allowedPrincipals = registerOutput<List<String>>(
      'allowedPrincipals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    availabilityZones = registerOutput<List<String>>(
      'availabilityZones',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    baseEndpointDnsNames = registerOutput<List<String>>(
      'baseEndpointDnsNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    gatewayLoadBalancerArns = registerOutput<List<String>?>(
      'gatewayLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    managesVpcEndpoints = registerOutput<bool>('managesVpcEndpoints');
    networkLoadBalancerArns = registerOutput<List<String>?>(
      'networkLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateDnsName = registerOutput<String>('privateDnsName');
    privateDnsNameConfigurations =
        registerOutput<List<VpcEndpointServicePrivateDnsNameConfiguration>>(
          'privateDnsNameConfigurations',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              VpcEndpointServicePrivateDnsNameConfiguration.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    serviceName = registerOutput<String>('serviceName');
    serviceType = registerOutput<String>('serviceType');
    state = registerOutput<String>('state');
    supportedIpAddressTypes = registerOutput<List<String>>(
      'supportedIpAddressTypes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportedRegions = registerOutput<List<String>>(
      'supportedRegions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
  }

  /// Gets an existing [VpcEndpointService] resource's state with the given [name] and [id].
  static VpcEndpointService get(
    String name,
    pulumi.Input<String> id, {
    VpcEndpointServiceState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VpcEndpointService._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VpcEndpointService._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/vpcEndpointService:VpcEndpointService',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    acceptanceRequired = registerOutput<bool>('acceptanceRequired');
    allowedPrincipals = registerOutput<List<String>>(
      'allowedPrincipals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    availabilityZones = registerOutput<List<String>>(
      'availabilityZones',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    baseEndpointDnsNames = registerOutput<List<String>>(
      'baseEndpointDnsNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    gatewayLoadBalancerArns = registerOutput<List<String>?>(
      'gatewayLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    managesVpcEndpoints = registerOutput<bool>('managesVpcEndpoints');
    networkLoadBalancerArns = registerOutput<List<String>?>(
      'networkLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateDnsName = registerOutput<String>('privateDnsName');
    privateDnsNameConfigurations =
        registerOutput<List<VpcEndpointServicePrivateDnsNameConfiguration>>(
          'privateDnsNameConfigurations',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              VpcEndpointServicePrivateDnsNameConfiguration.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    serviceName = registerOutput<String>('serviceName');
    serviceType = registerOutput<String>('serviceType');
    this.state = registerOutput<String>('state');
    supportedIpAddressTypes = registerOutput<List<String>>(
      'supportedIpAddressTypes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportedRegions = registerOutput<List<String>>(
      'supportedRegions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
  }

  /// Creates a typed reference to an existing [VpcEndpointService] resource.
  VpcEndpointService.reference(String urn)
    : super(
        'aws:ec2/vpcEndpointService:VpcEndpointService',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    acceptanceRequired = registerOutput<bool>('acceptanceRequired');
    allowedPrincipals = registerOutput<List<String>>(
      'allowedPrincipals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    availabilityZones = registerOutput<List<String>>(
      'availabilityZones',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    baseEndpointDnsNames = registerOutput<List<String>>(
      'baseEndpointDnsNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    gatewayLoadBalancerArns = registerOutput<List<String>?>(
      'gatewayLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    managesVpcEndpoints = registerOutput<bool>('managesVpcEndpoints');
    networkLoadBalancerArns = registerOutput<List<String>?>(
      'networkLoadBalancerArns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privateDnsName = registerOutput<String>('privateDnsName');
    privateDnsNameConfigurations =
        registerOutput<List<VpcEndpointServicePrivateDnsNameConfiguration>>(
          'privateDnsNameConfigurations',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              VpcEndpointServicePrivateDnsNameConfiguration.fromMap,
            ),
          ),
        );
    region = registerOutput<String>('region');
    serviceName = registerOutput<String>('serviceName');
    serviceType = registerOutput<String>('serviceType');
    state = registerOutput<String>('state');
    supportedIpAddressTypes = registerOutput<List<String>>(
      'supportedIpAddressTypes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportedRegions = registerOutput<List<String>>(
      'supportedRegions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
  }
}
