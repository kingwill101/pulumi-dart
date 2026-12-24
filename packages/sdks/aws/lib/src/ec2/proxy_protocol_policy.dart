import 'package:pulumi/pulumi.dart' as pulumi;

import 'proxy_protocol_policy_args.dart';
import 'proxy_protocol_policy_state.dart';

/// Provides a proxy protocol policy, which allows an ELB to carry a client connection information to a backend.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const lb = new aws.elb.LoadBalancer("lb", {
///     listeners: [
///         {
///             instancePort: 25,
///             instanceProtocol: "tcp",
///             lbPort: 25,
///             lbProtocol: "tcp",
///         },
///         {
///             instancePort: 587,
///             instanceProtocol: "tcp",
///             lbPort: 587,
///             lbProtocol: "tcp",
///         },
///     ],
///     name: "test-lb",
///     availabilityZones: ["us-east-1a"],
/// });
/// const smtp = new aws.ec2.ProxyProtocolPolicy("smtp", {
///     loadBalancer: lb.name,
///     instancePorts: [
///         "25",
///         "587",
///     ],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// lb = aws.elb.LoadBalancer("lb",
///     listeners=[
///         {
///             "instance_port": 25,
///             "instance_protocol": "tcp",
///             "lb_port": 25,
///             "lb_protocol": "tcp",
///         },
///         {
///             "instance_port": 587,
///             "instance_protocol": "tcp",
///             "lb_port": 587,
///             "lb_protocol": "tcp",
///         },
///     ],
///     name="test-lb",
///     availability_zones=["us-east-1a"])
/// smtp = aws.ec2.ProxyProtocolPolicy("smtp",
///     load_balancer=lb.name,
///     instance_ports=[
///         "25",
///         "587",
///     ])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var lb = new Aws.Elb.LoadBalancer("lb", new()
///     {
///         Listeners = new[]
///         {
///             new Aws.Elb.Inputs.LoadBalancerListenerArgs
///             {
///                 InstancePort = 25,
///                 InstanceProtocol = "tcp",
///                 LbPort = 25,
///                 LbProtocol = "tcp",
///             },
///             new Aws.Elb.Inputs.LoadBalancerListenerArgs
///             {
///                 InstancePort = 587,
///                 InstanceProtocol = "tcp",
///                 LbPort = 587,
///                 LbProtocol = "tcp",
///             },
///         },
///         Name = "test-lb",
///         AvailabilityZones = new[]
///         {
///             "us-east-1a",
///         },
///     });
///
///     var smtp = new Aws.Ec2.ProxyProtocolPolicy("smtp", new()
///     {
///         LoadBalancer = lb.Name,
///         InstancePorts = new[]
///         {
///             "25",
///             "587",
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
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/elb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		lb, err := elb.NewLoadBalancer(ctx, "lb", &elb.LoadBalancerArgs{
/// 			Listeners: elb.LoadBalancerListenerArray{
/// 				&elb.LoadBalancerListenerArgs{
/// 					InstancePort:     pulumi.Int(25),
/// 					InstanceProtocol: pulumi.String("tcp"),
/// 					LbPort:           pulumi.Int(25),
/// 					LbProtocol:       pulumi.String("tcp"),
/// 				},
/// 				&elb.LoadBalancerListenerArgs{
/// 					InstancePort:     pulumi.Int(587),
/// 					InstanceProtocol: pulumi.String("tcp"),
/// 					LbPort:           pulumi.Int(587),
/// 					LbProtocol:       pulumi.String("tcp"),
/// 				},
/// 			},
/// 			Name: pulumi.String("test-lb"),
/// 			AvailabilityZones: pulumi.StringArray{
/// 				pulumi.String("us-east-1a"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewProxyProtocolPolicy(ctx, "smtp", &ec2.ProxyProtocolPolicyArgs{
/// 			LoadBalancer: lb.Name,
/// 			InstancePorts: pulumi.StringArray{
/// 				pulumi.String("25"),
/// 				pulumi.String("587"),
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
/// resource "aws_elb_load_balancer" "lb" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   listeners {
///     instance_port     = 25
///     instance_protocol = "tcp"
///     lb_port           = 25
///     lb_protocol       = "tcp"
///   }
///   listeners {
///     instance_port     = 587
///     instance_protocol = "tcp"
///     lb_port           = 587
///     lb_protocol       = "tcp"
///   }
///   name               = "test-lb"
///   availability_zones = ["us-east-1a"]
/// }
/// resource "aws_ec2_proxy_protocol_policy" "smtp" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   load_balancer  = aws_elb_load_balancer.lb.name
///   instance_ports = ["25", "587"]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.elb.LoadBalancer;
/// import com.pulumi.aws.elb.LoadBalancerArgs;
/// import com.pulumi.aws.elb.inputs.LoadBalancerListenerArgs;
/// import com.pulumi.aws.ec2.ProxyProtocolPolicy;
/// import com.pulumi.aws.ec2.ProxyProtocolPolicyArgs;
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
///         var lb = new LoadBalancer("lb", LoadBalancerArgs.builder()
///             .listeners(
///                 LoadBalancerListenerArgs.builder()
///                     .instancePort(25)
///                     .instanceProtocol("tcp")
///                     .lbPort(25)
///                     .lbProtocol("tcp")
///                     .build(),
///                 LoadBalancerListenerArgs.builder()
///                     .instancePort(587)
///                     .instanceProtocol("tcp")
///                     .lbPort(587)
///                     .lbProtocol("tcp")
///                     .build())
///             .name("test-lb")
///             .availabilityZones("us-east-1a")
///             .build());
///
///         var smtp = new ProxyProtocolPolicy("smtp", ProxyProtocolPolicyArgs.builder()
///             .loadBalancer(lb.name())
///             .instancePorts(
///                 "25",
///                 "587")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   lb:
///     type: aws:elb:LoadBalancer
///     properties:
///       listeners:
///         - instancePort: 25
///           instanceProtocol: tcp
///           lbPort: 25
///           lbProtocol: tcp
///         - instancePort: 587
///           instanceProtocol: tcp
///           lbPort: 587
///           lbProtocol: tcp
///       name: test-lb
///       availabilityZones:
///         - us-east-1a
///   smtp:
///     type: aws:ec2:ProxyProtocolPolicy
///     properties:
///       loadBalancer: ${lb.name}
///       instancePorts:
///         - '25'
///         - '587'
/// ```
class ProxyProtocolPolicy extends pulumi.CustomResource {
  /// List of instance ports to which the policy should be applied. This can be specified if the protocol is SSL or TCP.
  late final pulumi.Output<List<String>> instancePorts;

  /// Load balancer to which the policy should be attached.
  late final pulumi.Output<String> loadBalancer;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Creates a new [ProxyProtocolPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProxyProtocolPolicy]. {@macro pulumi_ec2_proxy_protocol_policy_proxy_protocol_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProxyProtocolPolicy(
    String name, {
    ProxyProtocolPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/proxyProtocolPolicy:ProxyProtocolPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    instancePorts = registerOutput<List<String>>(
      'instancePorts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    loadBalancer = registerOutput<String>('loadBalancer');
    region = registerOutput<String>('region');
  }

  /// Gets an existing [ProxyProtocolPolicy] resource's state with the given [name] and [id].
  static ProxyProtocolPolicy get(
    String name,
    pulumi.Input<String> id, {
    ProxyProtocolPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProxyProtocolPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProxyProtocolPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ec2/proxyProtocolPolicy:ProxyProtocolPolicy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    instancePorts = registerOutput<List<String>>(
      'instancePorts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    loadBalancer = registerOutput<String>('loadBalancer');
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [ProxyProtocolPolicy] resource.
  ProxyProtocolPolicy.reference(String urn)
    : super(
        'aws:ec2/proxyProtocolPolicy:ProxyProtocolPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    instancePorts = registerOutput<List<String>>(
      'instancePorts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    loadBalancer = registerOutput<String>('loadBalancer');
    region = registerOutput<String>('region');
  }
}
