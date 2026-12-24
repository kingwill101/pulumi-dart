import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_policies_exclusive_args.dart';
import 'group_policies_exclusive_state.dart';

/// Resource for maintaining exclusive management of inline policies assigned to an AWS IAM (Identity & Access Management) group.
///
/// &gt; This resource takes exclusive ownership over inline policies assigned to a group. This includes removal of inline policies which are not explicitly configured. To prevent persistent drift, ensure any `aws.iam.GroupPolicy` resources managed alongside this resource are included in the `policyNames` argument.
///
/// &gt; Destruction of this resource means Terraform will no longer manage reconciliation of the configured inline policy assignments. It __will not__ delete the configured policies from the group.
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
/// const example = new aws.iam.GroupPoliciesExclusive("example", {
///     groupName: exampleAwsIamGroup.name,
///     policyNames: [exampleAwsIamGroupPolicy.name],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.iam.GroupPoliciesExclusive("example",
///     group_name=example_aws_iam_group["name"],
///     policy_names=[example_aws_iam_group_policy["name"]])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Iam.GroupPoliciesExclusive("example", new()
///     {
///         GroupName = exampleAwsIamGroup.Name,
///         PolicyNames = new[]
///         {
///             exampleAwsIamGroupPolicy.Name,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := iam.NewGroupPoliciesExclusive(ctx, "example", &iam.GroupPoliciesExclusiveArgs{
/// 			GroupName: pulumi.Any(exampleAwsIamGroup.Name),
/// 			PolicyNames: pulumi.StringArray{
/// 				exampleAwsIamGroupPolicy.Name,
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
/// resource "aws_iam_group_policies_exclusive" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   group_name   = exampleAwsIamGroup.name
///   policy_names = [exampleAwsIamGroupPolicy.name]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iam.GroupPoliciesExclusive;
/// import com.pulumi.aws.iam.GroupPoliciesExclusiveArgs;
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
///         var example = new GroupPoliciesExclusive("example", GroupPoliciesExclusiveArgs.builder()
///             .groupName(exampleAwsIamGroup.get("name"))
///             .policyNames(exampleAwsIamGroupPolicy.get("name"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:iam:GroupPoliciesExclusive
///     properties:
///       groupName: ${exampleAwsIamGroup.name}
///       policyNames:
///         - ${exampleAwsIamGroupPolicy.name}
/// ```
///
///
/// ### Disallow Inline Policies
///
/// To automatically remove any configured inline policies, set the `policyNames` argument to an empty list.
///
/// &gt; This will not __prevent__ inline policies from being assigned to a group via Terraform (or any other interface). This resource enables bringing inline policy assignments into a configured state, however, this reconciliation happens only when `apply` is proactively run.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.iam.GroupPoliciesExclusive("example", {
///     groupName: exampleAwsIamGroup.name,
///     policyNames: [],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.iam.GroupPoliciesExclusive("example",
///     group_name=example_aws_iam_group["name"],
///     policy_names=[])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Iam.GroupPoliciesExclusive("example", new()
///     {
///         GroupName = exampleAwsIamGroup.Name,
///         PolicyNames = new() {},
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := iam.NewGroupPoliciesExclusive(ctx, "example", &iam.GroupPoliciesExclusiveArgs{
/// 			GroupName:   pulumi.Any(exampleAwsIamGroup.Name),
/// 			PolicyNames: pulumi.StringArray{},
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
/// resource "aws_iam_group_policies_exclusive" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   group_name   = exampleAwsIamGroup.name
///   policy_names = []
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iam.GroupPoliciesExclusive;
/// import com.pulumi.aws.iam.GroupPoliciesExclusiveArgs;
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
///         var example = new GroupPoliciesExclusive("example", GroupPoliciesExclusiveArgs.builder()
///             .groupName(exampleAwsIamGroup.get("name"))
///             .policyNames()
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:iam:GroupPoliciesExclusive
///     properties:
///       groupName: ${exampleAwsIamGroup.name}
///       policyNames: []
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import exclusive management of inline policy assignments using the `groupName`. For example:
///
/// ```sh
/// $ pulumi import aws:iam/groupPoliciesExclusive:GroupPoliciesExclusive example MyGroup
/// ```
class GroupPoliciesExclusive extends pulumi.CustomResource {
  /// IAM group name.
  late final pulumi.Output<String> groupName;

  /// A list of inline policy names to be assigned to the group. Policies attached to this group but not configured in this argument will be removed.
  late final pulumi.Output<List<String>> policyNames;

  /// Creates a new [GroupPoliciesExclusive].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [GroupPoliciesExclusive]. {@macro pulumi_iam_group_policies_exclusive_group_policies_exclusive_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  GroupPoliciesExclusive(
    String name, {
    GroupPoliciesExclusiveArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:iam/groupPoliciesExclusive:GroupPoliciesExclusive',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    groupName = registerOutput<String>('groupName');
    policyNames = registerOutput<List<String>>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [GroupPoliciesExclusive] resource's state with the given [name] and [id].
  static GroupPoliciesExclusive get(
    String name,
    pulumi.Input<String> id, {
    GroupPoliciesExclusiveState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return GroupPoliciesExclusive._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  GroupPoliciesExclusive._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:iam/groupPoliciesExclusive:GroupPoliciesExclusive',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    groupName = registerOutput<String>('groupName');
    policyNames = registerOutput<List<String>>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [GroupPoliciesExclusive] resource.
  GroupPoliciesExclusive.reference(String urn)
    : super(
        'aws:iam/groupPoliciesExclusive:GroupPoliciesExclusive',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    groupName = registerOutput<String>('groupName');
    policyNames = registerOutput<List<String>>(
      'policyNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
