import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_authorization_args.dart';
import 'endpoint_authorization_state.dart';

/// Creates a new Amazon Redshift endpoint authorization.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.redshift.EndpointAuthorization("example", {
///     account: "01234567910",
///     clusterIdentifier: exampleAwsRedshiftCluster.clusterIdentifier,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.redshift.EndpointAuthorization("example",
///     account="01234567910",
///     cluster_identifier=example_aws_redshift_cluster["clusterIdentifier"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.RedShift.EndpointAuthorization("example", new()
///     {
///         Account = "01234567910",
///         ClusterIdentifier = exampleAwsRedshiftCluster.ClusterIdentifier,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/redshift"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := redshift.NewEndpointAuthorization(ctx, "example", &redshift.EndpointAuthorizationArgs{
/// 			Account:           pulumi.String("01234567910"),
/// 			ClusterIdentifier: pulumi.Any(exampleAwsRedshiftCluster.ClusterIdentifier),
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
/// resource "aws_redshift_endpoint_authorization" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   account            = "01234567910"
///   cluster_identifier = exampleAwsRedshiftCluster.clusterIdentifier
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.redshift.EndpointAuthorization;
/// import com.pulumi.aws.redshift.EndpointAuthorizationArgs;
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
///         var example = new EndpointAuthorization("example", EndpointAuthorizationArgs.builder()
///             .account("01234567910")
///             .clusterIdentifier(exampleAwsRedshiftCluster.get("clusterIdentifier"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:redshift:EndpointAuthorization
///     properties:
///       account: '01234567910'
///       clusterIdentifier: ${exampleAwsRedshiftCluster.clusterIdentifier}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Redshift endpoint authorization using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:redshift/endpointAuthorization:EndpointAuthorization example 01234567910:cluster-example-id
/// ```
class EndpointAuthorization extends pulumi.CustomResource {
  /// The Amazon Web Services account ID to grant access to.
  late final pulumi.Output<String> account;

  /// Indicates whether all VPCs in the grantee account are allowed access to the cluster.
  late final pulumi.Output<bool> allowedAllVpcs;

  /// The cluster identifier of the cluster to grant access to.
  late final pulumi.Output<String> clusterIdentifier;

  /// The number of Redshift-managed VPC endpoints created for the authorization.
  late final pulumi.Output<int> endpointCount;

  /// Indicates whether to force the revoke action. If true, the Redshift-managed VPC endpoints associated with the endpoint authorization are also deleted. Default value is `false`.
  late final pulumi.Output<bool?> forceDelete;

  /// The Amazon Web Services account ID of the grantee of the cluster.
  late final pulumi.Output<String> grantee;

  /// The Amazon Web Services account ID of the cluster owner.
  late final pulumi.Output<String> grantor;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// VPC identifiers to grant access to. If none are specified all VPCs in shared account are allowed.
  late final pulumi.Output<List<String>?> vpcIds;

  /// Creates a new [EndpointAuthorization].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EndpointAuthorization]. {@macro pulumi_redshift_endpoint_authorization_endpoint_authorization_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EndpointAuthorization(
    String name, {
    EndpointAuthorizationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:redshift/endpointAuthorization:EndpointAuthorization',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    account = registerOutput<String>('account');
    allowedAllVpcs = registerOutput<bool>('allowedAllVpcs');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    endpointCount = registerOutput<int>('endpointCount');
    forceDelete = registerOutput<bool?>('forceDelete');
    grantee = registerOutput<String>('grantee');
    grantor = registerOutput<String>('grantor');
    region = registerOutput<String>('region');
    vpcIds = registerOutput<List<String>?>(
      'vpcIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [EndpointAuthorization] resource's state with the given [name] and [id].
  static EndpointAuthorization get(
    String name,
    pulumi.Input<String> id, {
    EndpointAuthorizationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return EndpointAuthorization._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  EndpointAuthorization._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:redshift/endpointAuthorization:EndpointAuthorization',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    account = registerOutput<String>('account');
    allowedAllVpcs = registerOutput<bool>('allowedAllVpcs');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    endpointCount = registerOutput<int>('endpointCount');
    forceDelete = registerOutput<bool?>('forceDelete');
    grantee = registerOutput<String>('grantee');
    grantor = registerOutput<String>('grantor');
    region = registerOutput<String>('region');
    vpcIds = registerOutput<List<String>?>(
      'vpcIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [EndpointAuthorization] resource.
  EndpointAuthorization.reference(String urn)
    : super(
        'aws:redshift/endpointAuthorization:EndpointAuthorization',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    account = registerOutput<String>('account');
    allowedAllVpcs = registerOutput<bool>('allowedAllVpcs');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    endpointCount = registerOutput<int>('endpointCount');
    forceDelete = registerOutput<bool?>('forceDelete');
    grantee = registerOutput<String>('grantee');
    grantor = registerOutput<String>('grantor');
    region = registerOutput<String>('region');
    vpcIds = registerOutput<List<String>?>(
      'vpcIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
