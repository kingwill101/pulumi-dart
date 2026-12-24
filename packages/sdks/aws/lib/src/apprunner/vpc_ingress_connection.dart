import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ingress_connection_args.dart';
import 'vpc_ingress_connection_ingress_vpc_configuration.dart';
import 'vpc_ingress_connection_state.dart';

/// Manages an App Runner VPC Ingress Connection.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.apprunner.VpcIngressConnection("example", {
///     ingressVpcConfiguration: {
///         vpcId: _default.id,
///         vpcEndpointId: apprunner.id,
///     },
///     name: "example",
///     serviceArn: exampleAwsApprunnerService.arn,
///     tags: {
///         foo: "bar",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.apprunner.VpcIngressConnection("example",
///     ingress_vpc_configuration={
///         "vpc_id": default["id"],
///         "vpc_endpoint_id": apprunner["id"],
///     },
///     name="example",
///     service_arn=example_aws_apprunner_service["arn"],
///     tags={
///         "foo": "bar",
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
///     var example = new Aws.AppRunner.VpcIngressConnection("example", new()
///     {
///         IngressVpcConfiguration = new Aws.AppRunner.Inputs.VpcIngressConnectionIngressVpcConfigurationArgs
///         {
///             VpcId = @default.Id,
///             VpcEndpointId = apprunner.Id,
///         },
///         Name = "example",
///         ServiceArn = exampleAwsApprunnerService.Arn,
///         Tags =
///         {
///             { "foo", "bar" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/apprunner"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := apprunner.NewVpcIngressConnection(ctx, "example", &apprunner.VpcIngressConnectionArgs{
/// 			IngressVpcConfiguration: &apprunner.VpcIngressConnectionIngressVpcConfigurationArgs{
/// 				VpcId:         pulumi.Any(_default.Id),
/// 				VpcEndpointId: pulumi.Any(apprunner.Id),
/// 			},
/// 			Name:       pulumi.String("example"),
/// 			ServiceArn: pulumi.Any(exampleAwsApprunnerService.Arn),
/// 			Tags: pulumi.StringMap{
/// 				"foo": pulumi.String("bar"),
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
/// resource "aws_apprunner_vpc_ingress_connection" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ingress_vpc_configuration {
///     vpc_id          = default.id
///     vpc_endpoint_id = apprunner.id
///   }
///   name        = "example"
///   service_arn = exampleAwsApprunnerService.arn
///   tags = {
///     "foo" = "bar"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.apprunner.VpcIngressConnection;
/// import com.pulumi.aws.apprunner.VpcIngressConnectionArgs;
/// import com.pulumi.aws.apprunner.inputs.VpcIngressConnectionIngressVpcConfigurationArgs;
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
///         var example = new VpcIngressConnection("example", VpcIngressConnectionArgs.builder()
///             .ingressVpcConfiguration(VpcIngressConnectionIngressVpcConfigurationArgs.builder()
///                 .vpcId(default_.get("id"))
///                 .vpcEndpointId(apprunner.get("id"))
///                 .build())
///             .name("example")
///             .serviceArn(exampleAwsApprunnerService.get("arn"))
///             .tags(Map.of("foo", "bar"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:apprunner:VpcIngressConnection
///     properties:
///       ingressVpcConfiguration:
///         vpcId: ${default.id}
///         vpcEndpointId: ${apprunner.id}
///       name: example
///       serviceArn: ${exampleAwsApprunnerService.arn}
///       tags:
///         foo: bar
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the App Runner VPC ingress connection.
///
///
/// Using `pulumi import`, import App Runner VPC Ingress Connection using the `arn`. For example:
///
/// ```sh
/// $ pulumi import aws:apprunner/vpcIngressConnection:VpcIngressConnection example "arn:aws:apprunner:us-west-2:837424938642:vpcingressconnection/example/b379f86381d74825832c2e82080342fa"
/// ```
class VpcIngressConnection extends pulumi.CustomResource {
  /// ARN of the VPC Ingress Connection.
  late final pulumi.Output<String> arn;

  /// Domain name associated with the VPC Ingress Connection resource.
  late final pulumi.Output<String> domainName;

  /// Specifications for the customer’s Amazon VPC and the related AWS PrivateLink VPC endpoint that are used to create the VPC Ingress Connection resource. See `ingressVpcConfiguration` Block below for more details.
  late final pulumi.Output<VpcIngressConnectionIngressVpcConfiguration>
  ingressVpcConfiguration;

  /// Name for the VPC Ingress Connection resource. It must be unique across all the active VPC Ingress Connections in your AWS account in the AWS Region.
  late final pulumi.Output<String> name;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ARN for this App Runner service that is used to create the VPC Ingress Connection resource.
  late final pulumi.Output<String> serviceArn;

  /// Current status of the VPC Ingress Connection.
  late final pulumi.Output<String> status;

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [VpcIngressConnection].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VpcIngressConnection]. {@macro pulumi_apprunner_vpc_ingress_connection_vpc_ingress_connection_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VpcIngressConnection(
    String name, {
    VpcIngressConnectionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:apprunner/vpcIngressConnection:VpcIngressConnection',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    ingressVpcConfiguration =
        registerOutput<VpcIngressConnectionIngressVpcConfiguration>(
          'ingressVpcConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            VpcIngressConnectionIngressVpcConfiguration.fromMap,
          ),
        );
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    serviceArn = registerOutput<String>('serviceArn');
    status = registerOutput<String>('status');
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

  /// Gets an existing [VpcIngressConnection] resource's state with the given [name] and [id].
  static VpcIngressConnection get(
    String name,
    pulumi.Input<String> id, {
    VpcIngressConnectionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VpcIngressConnection._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VpcIngressConnection._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:apprunner/vpcIngressConnection:VpcIngressConnection',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    ingressVpcConfiguration =
        registerOutput<VpcIngressConnectionIngressVpcConfiguration>(
          'ingressVpcConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            VpcIngressConnectionIngressVpcConfiguration.fromMap,
          ),
        );
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    serviceArn = registerOutput<String>('serviceArn');
    status = registerOutput<String>('status');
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

  /// Creates a typed reference to an existing [VpcIngressConnection] resource.
  VpcIngressConnection.reference(String urn)
    : super(
        'aws:apprunner/vpcIngressConnection:VpcIngressConnection',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    ingressVpcConfiguration =
        registerOutput<VpcIngressConnectionIngressVpcConfiguration>(
          'ingressVpcConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            VpcIngressConnectionIngressVpcConfiguration.fromMap,
          ),
        );
    name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    serviceArn = registerOutput<String>('serviceArn');
    status = registerOutput<String>('status');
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
