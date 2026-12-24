import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_server_policy_args.dart';
import 'load_balancer_backend_server_policy_state.dart';

/// Attaches a load balancer policy to an ELB backend server.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
/// import * as std from "@pulumi/std";
///
/// const wu_tang = new aws.elb.LoadBalancer("wu-tang", {
///     listeners: [{
///         instancePort: 443,
///         instanceProtocol: "http",
///         lbPort: 443,
///         lbProtocol: "https",
///         sslCertificateId: "arn:aws:iam::000000000000:server-certificate/wu-tang.net",
///     }],
///     name: "wu-tang",
///     availabilityZones: ["us-east-1a"],
///     tags: {
///         Name: "wu-tang",
///     },
/// });
/// const wu_tang_ca_pubkey_policy = new aws.elb.LoadBalancerPolicy("wu-tang-ca-pubkey-policy", {
///     policyAttributes: [{
///         name: "PublicKey",
///         value: std.file({
///             input: "wu-tang-pubkey",
///         }).then(invoke => invoke.result),
///     }],
///     loadBalancerName: wu_tang.name,
///     policyName: "wu-tang-ca-pubkey-policy",
///     policyTypeName: "PublicKeyPolicyType",
/// });
/// const wu_tang_root_ca_backend_auth_policy = new aws.elb.LoadBalancerPolicy("wu-tang-root-ca-backend-auth-policy", {
///     policyAttributes: [{
///         name: "PublicKeyPolicyName",
///         value: wu_tang_root_ca_pubkey_policy.policyName,
///     }],
///     loadBalancerName: wu_tang.name,
///     policyName: "wu-tang-root-ca-backend-auth-policy",
///     policyTypeName: "BackendServerAuthenticationPolicyType",
/// });
/// const wu_tang_backend_auth_policies_443 = new aws.elb.LoadBalancerBackendServerPolicy("wu-tang-backend-auth-policies-443", {
///     loadBalancerName: wu_tang.name,
///     instancePort: 443,
///     policyNames: [wu_tang_root_ca_backend_auth_policy.policyName],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
/// import pulumi_std as std
///
/// wu_tang = aws.elb.LoadBalancer("wu-tang",
///     listeners=[{
///         "instance_port": 443,
///         "instance_protocol": "http",
///         "lb_port": 443,
///         "lb_protocol": "https",
///         "ssl_certificate_id": "arn:aws:iam::000000000000:server-certificate/wu-tang.net",
///     }],
///     name="wu-tang",
///     availability_zones=["us-east-1a"],
///     tags={
///         "Name": "wu-tang",
///     })
/// wu_tang_ca_pubkey_policy = aws.elb.LoadBalancerPolicy("wu-tang-ca-pubkey-policy",
///     policy_attributes=[{
///         "name": "PublicKey",
///         "value": std.file(input="wu-tang-pubkey").result,
///     }],
///     load_balancer_name=wu_tang.name,
///     policy_name="wu-tang-ca-pubkey-policy",
///     policy_type_name="PublicKeyPolicyType")
/// wu_tang_root_ca_backend_auth_policy = aws.elb.LoadBalancerPolicy("wu-tang-root-ca-backend-auth-policy",
///     policy_attributes=[{
///         "name": "PublicKeyPolicyName",
///         "value": wu_tang_root_ca_pubkey_policy["policyName"],
///     }],
///     load_balancer_name=wu_tang.name,
///     policy_name="wu-tang-root-ca-backend-auth-policy",
///     policy_type_name="BackendServerAuthenticationPolicyType")
/// wu_tang_backend_auth_policies_443 = aws.elb.LoadBalancerBackendServerPolicy("wu-tang-backend-auth-policies-443",
///     load_balancer_name=wu_tang.name,
///     instance_port=443,
///     policy_names=[wu_tang_root_ca_backend_auth_policy.policy_name])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
/// using Std = Pulumi.Std;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var wu_tang = new Aws.Elb.LoadBalancer("wu-tang", new()
///     {
///         Listeners = new[]
///         {
///             new Aws.Elb.Inputs.LoadBalancerListenerArgs
///             {
///                 InstancePort = 443,
///                 InstanceProtocol = "http",
///                 LbPort = 443,
///                 LbProtocol = "https",
///                 SslCertificateId = "arn:aws:iam::000000000000:server-certificate/wu-tang.net",
///             },
///         },
///         Name = "wu-tang",
///         AvailabilityZones = new[]
///         {
///             "us-east-1a",
///         },
///         Tags =
///         {
///             { "Name", "wu-tang" },
///         },
///     });
///
///     var wu_tang_ca_pubkey_policy = new Aws.Elb.LoadBalancerPolicy("wu-tang-ca-pubkey-policy", new()
///     {
///         PolicyAttributes = new[]
///         {
///             new Aws.Elb.Inputs.LoadBalancerPolicyPolicyAttributeArgs
///             {
///                 Name = "PublicKey",
///                 Value = Std.File.Invoke(new()
///                 {
///                     Input = "wu-tang-pubkey",
///                 }).Apply(invoke => invoke.Result),
///             },
///         },
///         LoadBalancerName = wu_tang.Name,
///         PolicyName = "wu-tang-ca-pubkey-policy",
///         PolicyTypeName = "PublicKeyPolicyType",
///     });
///
///     var wu_tang_root_ca_backend_auth_policy = new Aws.Elb.LoadBalancerPolicy("wu-tang-root-ca-backend-auth-policy", new()
///     {
///         PolicyAttributes = new[]
///         {
///             new Aws.Elb.Inputs.LoadBalancerPolicyPolicyAttributeArgs
///             {
///                 Name = "PublicKeyPolicyName",
///                 Value = wu_tang_root_ca_pubkey_policy.PolicyName,
///             },
///         },
///         LoadBalancerName = wu_tang.Name,
///         PolicyName = "wu-tang-root-ca-backend-auth-policy",
///         PolicyTypeName = "BackendServerAuthenticationPolicyType",
///     });
///
///     var wu_tang_backend_auth_policies_443 = new Aws.Elb.LoadBalancerBackendServerPolicy("wu-tang-backend-auth-policies-443", new()
///     {
///         LoadBalancerName = wu_tang.Name,
///         InstancePort = 443,
///         PolicyNames = new[]
///         {
///             wu_tang_root_ca_backend_auth_policy.PolicyName,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/elb"
/// 	"github.com/pulumi/pulumi-std/sdk/go/std"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		wu_tang, err := elb.NewLoadBalancer(ctx, "wu-tang", &elb.LoadBalancerArgs{
/// 			Listeners: elb.LoadBalancerListenerArray{
/// 				&elb.LoadBalancerListenerArgs{
/// 					InstancePort:     pulumi.Int(443),
/// 					InstanceProtocol: pulumi.String("http"),
/// 					LbPort:           pulumi.Int(443),
/// 					LbProtocol:       pulumi.String("https"),
/// 					SslCertificateId: pulumi.String("arn:aws:iam::000000000000:server-certificate/wu-tang.net"),
/// 				},
/// 			},
/// 			Name: pulumi.String("wu-tang"),
/// 			AvailabilityZones: pulumi.StringArray{
/// 				pulumi.String("us-east-1a"),
/// 			},
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("wu-tang"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		invokeFile, err := std.File(ctx, &std.FileArgs{
/// 			Input: "wu-tang-pubkey",
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = elb.NewLoadBalancerPolicy(ctx, "wu-tang-ca-pubkey-policy", &elb.LoadBalancerPolicyArgs{
/// 			PolicyAttributes: elb.LoadBalancerPolicyPolicyAttributeArray{
/// 				&elb.LoadBalancerPolicyPolicyAttributeArgs{
/// 					Name:  pulumi.String("PublicKey"),
/// 					Value: pulumi.String(invokeFile.Result),
/// 				},
/// 			},
/// 			LoadBalancerName: wu_tang.Name,
/// 			PolicyName:       pulumi.String("wu-tang-ca-pubkey-policy"),
/// 			PolicyTypeName:   pulumi.String("PublicKeyPolicyType"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		wu_tang_root_ca_backend_auth_policy, err := elb.NewLoadBalancerPolicy(ctx, "wu-tang-root-ca-backend-auth-policy", &elb.LoadBalancerPolicyArgs{
/// 			PolicyAttributes: elb.LoadBalancerPolicyPolicyAttributeArray{
/// 				&elb.LoadBalancerPolicyPolicyAttributeArgs{
/// 					Name:  pulumi.String("PublicKeyPolicyName"),
/// 					Value: pulumi.Any(wu_tang_root_ca_pubkey_policy.PolicyName),
/// 				},
/// 			},
/// 			LoadBalancerName: wu_tang.Name,
/// 			PolicyName:       pulumi.String("wu-tang-root-ca-backend-auth-policy"),
/// 			PolicyTypeName:   pulumi.String("BackendServerAuthenticationPolicyType"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = elb.NewLoadBalancerBackendServerPolicy(ctx, "wu-tang-backend-auth-policies-443", &elb.LoadBalancerBackendServerPolicyArgs{
/// 			LoadBalancerName: wu_tang.Name,
/// 			InstancePort:     pulumi.Int(443),
/// 			PolicyNames: pulumi.StringArray{
/// 				wu_tang_root_ca_backend_auth_policy.PolicyName,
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
///     std = {
///       source = "pulumi/std"
///     }
///   }
/// }
///
/// resource "aws_elb_load_balancer" "wu-tang" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   listeners {
///     instance_port      = 443
///     instance_protocol  = "http"
///     lb_port            = 443
///     lb_protocol        = "https"
///     ssl_certificate_id = "arn:aws:iam::000000000000:server-certificate/wu-tang.net"
///   }
///   name               = "wu-tang"
///   availability_zones = ["us-east-1a"]
///   tags = {
///     "Name" = "wu-tang"
///   }
/// }
/// resource "aws_elb_load_balancer_policy" "wu-tang-ca-pubkey-policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   policy_attributes {
///     name  = "PublicKey"
///     value = file("wu-tang-pubkey")
///   }
///   load_balancer_name = aws_elb_load_balancer.wu-tang.name
///   policy_name        = "wu-tang-ca-pubkey-policy"
///   policy_type_name   = "PublicKeyPolicyType"
/// }
/// resource "aws_elb_load_balancer_policy" "wu-tang-root-ca-backend-auth-policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   policy_attributes {
///     name  = "PublicKeyPolicyName"
///     value = wu-tang-root-ca-pubkey-policy.policyName
///   }
///   load_balancer_name = aws_elb_load_balancer.wu-tang.name
///   policy_name        = "wu-tang-root-ca-backend-auth-policy"
///   policy_type_name   = "BackendServerAuthenticationPolicyType"
/// }
/// resource "aws_elb_load_balancer_backend_server_policy" "wu-tang-backend-auth-policies-443" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   load_balancer_name = aws_elb_load_balancer.wu-tang.name
///   instance_port      = 443
///   policy_names       = [aws_elb_load_balancer_policy.wu-tang-root-ca-backend-auth-policy.policy_name]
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
/// import com.pulumi.aws.elb.LoadBalancerPolicy;
/// import com.pulumi.aws.elb.LoadBalancerPolicyArgs;
/// import com.pulumi.aws.elb.inputs.LoadBalancerPolicyPolicyAttributeArgs;
/// import com.pulumi.std.StdFunctions;
/// import com.pulumi.std.inputs.FileArgs;
/// import com.pulumi.aws.elb.LoadBalancerBackendServerPolicy;
/// import com.pulumi.aws.elb.LoadBalancerBackendServerPolicyArgs;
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
///         var wu_tang = new LoadBalancer("wu-tang", LoadBalancerArgs.builder()
///             .listeners(LoadBalancerListenerArgs.builder()
///                 .instancePort(443)
///                 .instanceProtocol("http")
///                 .lbPort(443)
///                 .lbProtocol("https")
///                 .sslCertificateId("arn:aws:iam::000000000000:server-certificate/wu-tang.net")
///                 .build())
///             .name("wu-tang")
///             .availabilityZones("us-east-1a")
///             .tags(Map.of("Name", "wu-tang"))
///             .build());
///
///         var wu_tang_ca_pubkey_policy = new LoadBalancerPolicy("wu-tang-ca-pubkey-policy", LoadBalancerPolicyArgs.builder()
///             .policyAttributes(LoadBalancerPolicyPolicyAttributeArgs.builder()
///                 .name("PublicKey")
///                 .value(StdFunctions.file(FileArgs.builder()
///                     .input("wu-tang-pubkey")
///                     .build()).result())
///                 .build())
///             .loadBalancerName(wu_tang.name())
///             .policyName("wu-tang-ca-pubkey-policy")
///             .policyTypeName("PublicKeyPolicyType")
///             .build());
///
///         var wu_tang_root_ca_backend_auth_policy = new LoadBalancerPolicy("wu-tang-root-ca-backend-auth-policy", LoadBalancerPolicyArgs.builder()
///             .policyAttributes(LoadBalancerPolicyPolicyAttributeArgs.builder()
///                 .name("PublicKeyPolicyName")
///                 .value(wu_tang_root_ca_pubkey_policy.get("policyName"))
///                 .build())
///             .loadBalancerName(wu_tang.name())
///             .policyName("wu-tang-root-ca-backend-auth-policy")
///             .policyTypeName("BackendServerAuthenticationPolicyType")
///             .build());
///
///         var wu_tang_backend_auth_policies_443 = new LoadBalancerBackendServerPolicy("wu-tang-backend-auth-policies-443", LoadBalancerBackendServerPolicyArgs.builder()
///             .loadBalancerName(wu_tang.name())
///             .instancePort(443)
///             .policyNames(wu_tang_root_ca_backend_auth_policy.policyName())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   wu-tang:
///     type: aws:elb:LoadBalancer
///     properties:
///       listeners:
///         - instancePort: 443
///           instanceProtocol: http
///           lbPort: 443
///           lbProtocol: https
///           sslCertificateId: arn:aws:iam::000000000000:server-certificate/wu-tang.net
///       name: wu-tang
///       availabilityZones:
///         - us-east-1a
///       tags:
///         Name: wu-tang
///   wu-tang-ca-pubkey-policy:
///     type: aws:elb:LoadBalancerPolicy
///     properties:
///       policyAttributes:
///         - name: PublicKey
///           value:
///             fn::invoke:
///               function: std:file
///               arguments:
///                 input: wu-tang-pubkey
///               return: result
///       loadBalancerName: ${["wu-tang"].name}
///       policyName: wu-tang-ca-pubkey-policy
///       policyTypeName: PublicKeyPolicyType
///   wu-tang-root-ca-backend-auth-policy:
///     type: aws:elb:LoadBalancerPolicy
///     properties:
///       policyAttributes:
///         - name: PublicKeyPolicyName
///           value: ${["wu-tang-root-ca-pubkey-policy"].policyName}
///       loadBalancerName: ${["wu-tang"].name}
///       policyName: wu-tang-root-ca-backend-auth-policy
///       policyTypeName: BackendServerAuthenticationPolicyType
///   wu-tang-backend-auth-policies-443:
///     type: aws:elb:LoadBalancerBackendServerPolicy
///     properties:
///       loadBalancerName: ${["wu-tang"].name}
///       instancePort: 443
///       policyNames:
///         - ${["wu-tang-root-ca-backend-auth-policy"].policyName}
/// ```
class LoadBalancerBackendServerPolicy extends pulumi.CustomResource {
  /// The instance port to apply the policy to.
  late final pulumi.Output<int> instancePort;

  /// The load balancer to attach the policy to.
  late final pulumi.Output<String> loadBalancerName;

  /// List of Policy Names to apply to the backend server.
  late final pulumi.Output<List<String>?> policyNames;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Creates a new [LoadBalancerBackendServerPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [LoadBalancerBackendServerPolicy]. {@macro pulumi_elb_load_balancer_backend_server_policy_load_balancer_backend_server_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  LoadBalancerBackendServerPolicy(
    String name, {
    LoadBalancerBackendServerPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:elb/loadBalancerBackendServerPolicy:LoadBalancerBackendServerPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    instancePort = registerOutput<int>('instancePort');
    loadBalancerName = registerOutput<String>('loadBalancerName');
    policyNames = registerOutput<List<String>?>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
  }

  /// Gets an existing [LoadBalancerBackendServerPolicy] resource's state with the given [name] and [id].
  static LoadBalancerBackendServerPolicy get(
    String name,
    pulumi.Input<String> id, {
    LoadBalancerBackendServerPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return LoadBalancerBackendServerPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  LoadBalancerBackendServerPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:elb/loadBalancerBackendServerPolicy:LoadBalancerBackendServerPolicy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    instancePort = registerOutput<int>('instancePort');
    loadBalancerName = registerOutput<String>('loadBalancerName');
    policyNames = registerOutput<List<String>?>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [LoadBalancerBackendServerPolicy] resource.
  LoadBalancerBackendServerPolicy.reference(String urn)
    : super(
        'aws:elb/loadBalancerBackendServerPolicy:LoadBalancerBackendServerPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    instancePort = registerOutput<int>('instancePort');
    loadBalancerName = registerOutput<String>('loadBalancerName');
    policyNames = registerOutput<List<String>?>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    region = registerOutput<String>('region');
  }
}
