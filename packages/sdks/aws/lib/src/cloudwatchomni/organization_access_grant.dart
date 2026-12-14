import 'package:pulumi/pulumi.dart' as pulumi;
import 'organization_access_grant_args.dart';
import 'organization_access_grant_principal.dart';
import 'organization_access_grant_state.dart';

/// Manages a CloudWatch Omni Organization Access Grant. An organization access grant gives a principal a permission across an organization domain.
///
/// &gt; **NOTE:** This resource must be managed from the organization's management account, in the organization domain's home Region. Trusted access for the `observabilityadmin.amazonaws.com` service principal must be enabled in AWS Organizations.
///
/// &gt; **NOTE:** CloudWatch Omni does not support updating an organization access grant, so changing any argument other than `tags` replaces it. Tags are updated in place.
///
/// &gt; **NOTE:** A principal can hold only one grant of each permission in an organization domain. Creating a duplicate returns `ConflictException`.
///
/// &gt; **NOTE:** CloudWatch Omni creates a service-managed grant for the creator alongside each organization domain. It cannot be deleted and is not managed by this resource.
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
/// const example = new aws.cloudwatchomni.OrganizationAccessGrant("example", {
///     principal: {
///         principalType: "IAM_ROLE",
///         principalId: exampleAwsIamRole.arn,
///     },
///     name: "example",
///     domainId: exampleAwsCloudwatchomniOrganizationDomain.domainId,
///     permission: "ADMIN",
///     tags: {
///         Environment: "production",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.cloudwatchomni.OrganizationAccessGrant("example",
///     principal={
///         "principal_type": "IAM_ROLE",
///         "principal_id": example_aws_iam_role["arn"],
///     },
///     name="example",
///     domain_id=example_aws_cloudwatchomni_organization_domain["domainId"],
///     permission="ADMIN",
///     tags={
///         "Environment": "production",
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
///     var example = new Aws.CloudWatchOmni.OrganizationAccessGrant("example", new()
///     {
///         Principal = new Aws.CloudWatchOmni.Inputs.OrganizationAccessGrantPrincipalArgs
///         {
///             PrincipalType = "IAM_ROLE",
///             PrincipalId = exampleAwsIamRole.Arn,
///         },
///         Name = "example",
///         DomainId = exampleAwsCloudwatchomniOrganizationDomain.DomainId,
///         Permission = "ADMIN",
///         Tags =
///         {
///             { "Environment", "production" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cloudwatchomni"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudwatchomni.NewOrganizationAccessGrant(ctx, "example", &cloudwatchomni.OrganizationAccessGrantArgs{
/// 			Principal: &cloudwatchomni.OrganizationAccessGrantPrincipalArgs{
/// 				PrincipalType: pulumi.String("IAM_ROLE"),
/// 				PrincipalId:   pulumi.Any(exampleAwsIamRole.Arn),
/// 			},
/// 			Name:       pulumi.String("example"),
/// 			DomainId:   pulumi.Any(exampleAwsCloudwatchomniOrganizationDomain.DomainId),
/// 			Permission: pulumi.String("ADMIN"),
/// 			Tags: pulumi.StringMap{
/// 				"Environment": pulumi.String("production"),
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
/// resource "aws_cloudwatchomni_organization_access_grant" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   principal {
///     principal_type = "IAM_ROLE"
///     principal_id   = exampleAwsIamRole.arn
///   }
///   name       = "example"
///   domain_id  = exampleAwsCloudwatchomniOrganizationDomain.domainId
///   permission = "ADMIN"
///   tags = {
///     "Environment" = "production"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cloudwatchomni.OrganizationAccessGrant;
/// import com.pulumi.aws.cloudwatchomni.OrganizationAccessGrantArgs;
/// import com.pulumi.aws.cloudwatchomni.inputs.OrganizationAccessGrantPrincipalArgs;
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
///         var example = new OrganizationAccessGrant("example", OrganizationAccessGrantArgs.builder()
///             .principal(OrganizationAccessGrantPrincipalArgs.builder()
///                 .principalType("IAM_ROLE")
///                 .principalId(exampleAwsIamRole.get("arn"))
///                 .build())
///             .name("example")
///             .domainId(exampleAwsCloudwatchomniOrganizationDomain.get("domainId"))
///             .permission("ADMIN")
///             .tags(Map.of("Environment", "production"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:cloudwatchomni:OrganizationAccessGrant
///     properties:
///       principal:
///         principalType: IAM_ROLE
///         principalId: ${exampleAwsIamRole.arn}
///       name: example
///       domainId: ${exampleAwsCloudwatchomniOrganizationDomain.domainId}
///       permission: ADMIN
///       tags:
///         Environment: production
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `grantId` (String) Organization access grant ID.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import a CloudWatch Omni Organization Access Grant using the `grantId`. For example:
///
/// ```sh
/// $ pulumi import aws:cloudwatchomni/organizationAccessGrant:OrganizationAccessGrant example 12345678-1234-1234-1234-123456789012
/// ```
class OrganizationAccessGrant extends pulumi.CustomResource {
  /// ARN of the organization access grant.
  late final pulumi.Output<String> arn;
  /// ID of the CloudWatch Omni organization domain the grant applies to. Changing this forces a new resource.
  late final pulumi.Output<String> domainId;
  /// Unique ID of the organization access grant.
  late final pulumi.Output<String> grantId;
  /// Who manages the organization access grant.
  late final pulumi.Output<String> grantType;
  /// Name of the access grant. Must be 1-64 characters and contain only letters, numbers, underscores (`_`) and hyphens (`-`). Changing this forces a new resource.
  late final pulumi.Output<String> name;
  /// Permission to grant. Valid value is `ADMIN`. Changing this forces a new resource.
  late final pulumi.Output<String> permission;
  /// Principal receiving the grant. See below. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<OrganizationAccessGrantPrincipal> principal;
  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [OrganizationAccessGrant].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationAccessGrant]. {@macro pulumi_cloudwatchomni_organization_access_grant_organization_access_grant_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationAccessGrant(
    String name, {
    OrganizationAccessGrantArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudwatchomni/organizationAccessGrant:OrganizationAccessGrant',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    domainId = registerOutput<String>('domainId');
    grantId = registerOutput<String>('grantId');
    grantType = registerOutput<String>('grantType');
    this.name = registerOutput<String>('name');
    permission = registerOutput<String>('permission');
    principal = registerOutput<OrganizationAccessGrantPrincipal>('principal', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return OrganizationAccessGrantPrincipal.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Gets an existing [OrganizationAccessGrant] resource's state with the given [name] and [id].
  static OrganizationAccessGrant get(
    String name,
    pulumi.Input<String> id, {
    OrganizationAccessGrantState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return OrganizationAccessGrant._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  OrganizationAccessGrant._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cloudwatchomni/organizationAccessGrant:OrganizationAccessGrant',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    domainId = registerOutput<String>('domainId');
    grantId = registerOutput<String>('grantId');
    grantType = registerOutput<String>('grantType');
    this.name = registerOutput<String>('name');
    permission = registerOutput<String>('permission');
    principal = registerOutput<OrganizationAccessGrantPrincipal>('principal', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return OrganizationAccessGrantPrincipal.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Creates a typed reference to an existing [OrganizationAccessGrant] resource.
  OrganizationAccessGrant.reference(String urn)
    : super(
        'aws:cloudwatchomni/organizationAccessGrant:OrganizationAccessGrant',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    domainId = registerOutput<String>('domainId');
    grantId = registerOutput<String>('grantId');
    grantType = registerOutput<String>('grantType');
    this.name = registerOutput<String>('name');
    permission = registerOutput<String>('permission');
    principal = registerOutput<OrganizationAccessGrantPrincipal>('principal', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return OrganizationAccessGrantPrincipal.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }
}
