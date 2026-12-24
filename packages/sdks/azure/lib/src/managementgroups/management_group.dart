import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_group_args.dart';
import 'management_group_state.dart';

/// Manages a Management Group.
///
/// &gt; **Note:** Configuring `subscriptionIds` is not supported when using the `azure.management.GroupSubscriptionAssociation` resource, results will be unpredictable.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
///
/// const current = azure.core.getSubscription({});
/// const exampleParent = new azure.management.Group("example_parent", {
///     displayName: "ParentGroup",
///     subscriptionIds: [current.then(current => current.subscriptionId)],
/// });
/// const exampleChild = new azure.management.Group("example_child", {
///     displayName: "ChildGroup",
///     parentManagementGroupId: exampleParent.id,
///     subscriptionIds: [current.then(current => current.subscriptionId)],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// current = azure.core.get_subscription()
/// example_parent = azure.management.Group("example_parent",
///     display_name="ParentGroup",
///     subscription_ids=[current.subscription_id])
/// example_child = azure.management.Group("example_child",
///     display_name="ChildGroup",
///     parent_management_group_id=example_parent.id,
///     subscription_ids=[current.subscription_id])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Azure = Pulumi.Azure;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Azure.Core.GetSubscription.Invoke();
///
///     var exampleParent = new Azure.Management.Group("example_parent", new()
///     {
///         DisplayName = "ParentGroup",
///         SubscriptionIds = new[]
///         {
///             current.Apply(getSubscriptionResult => getSubscriptionResult.SubscriptionId),
///         },
///     });
///
///     var exampleChild = new Azure.Management.Group("example_child", new()
///     {
///         DisplayName = "ChildGroup",
///         ParentManagementGroupId = exampleParent.Id,
///         SubscriptionIds = new[]
///         {
///             current.Apply(getSubscriptionResult => getSubscriptionResult.SubscriptionId),
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/management"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := core.LookupSubscription(ctx, &core.LookupSubscriptionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleParent, err := management.NewGroup(ctx, "example_parent", &management.GroupArgs{
/// 			DisplayName: pulumi.String("ParentGroup"),
/// 			SubscriptionIds: pulumi.StringArray{
/// 				pulumi.String(current.SubscriptionId),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = management.NewGroup(ctx, "example_child", &management.GroupArgs{
/// 			DisplayName:             pulumi.String("ChildGroup"),
/// 			ParentManagementGroupId: exampleParent.ID(),
/// 			SubscriptionIds: pulumi.StringArray{
/// 				pulumi.String(current.SubscriptionId),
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
///     azure = {
///       source = "pulumi/azure"
///     }
///   }
/// }
///
/// data "azure_core_subscription" "current" {
/// }
///
/// resource "azure_management_group" "example_parent" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   display_name     = "ParentGroup"
///   subscription_ids = [data.azure_core_subscription.current.subscription_id]
/// }
/// resource "azure_management_group" "example_child" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   display_name               = "ChildGroup"
///   parent_management_group_id = azure_management_group.example_parent.id
///   subscription_ids           = [data.azure_core_subscription.current.subscription_id]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azure.core.CoreFunctions;
/// import com.pulumi.azure.core.inputs.GetSubscriptionArgs;
/// import com.pulumi.azure.management.Group;
/// import com.pulumi.azure.management.GroupArgs;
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
///         final var current = CoreFunctions.getSubscription(GetSubscriptionArgs.builder()
///             .build());
///
///         var exampleParent = new Group("exampleParent", GroupArgs.builder()
///             .displayName("ParentGroup")
///             .subscriptionIds(current.subscriptionId())
///             .build());
///
///         var exampleChild = new Group("exampleChild", GroupArgs.builder()
///             .displayName("ChildGroup")
///             .parentManagementGroupId(exampleParent.id())
///             .subscriptionIds(current.subscriptionId())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleParent:
///     type: azure:management:Group
///     name: example_parent
///     properties:
///       displayName: ParentGroup
///       subscriptionIds:
///         - ${current.subscriptionId}
///   exampleChild:
///     type: azure:management:Group
///     name: example_child
///     properties:
///       displayName: ChildGroup
///       parentManagementGroupId: ${exampleParent.id}
///       subscriptionIds: # other subscription IDs can go here
///         - ${current.subscriptionId}
/// variables:
///   current:
///     fn::invoke:
///       function: azure:core:getSubscription
///       arguments: {}
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Microsoft.Management` - 2020-05-01
///
/// ## Import
///
/// Management Groups can be imported using the `management group resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:managementgroups/managementGroup:ManagementGroup example /providers/Microsoft.Management/managementGroups/group1
/// ```
class ManagementGroup extends pulumi.CustomResource {
  /// A friendly name for this Management Group. If not specified, this will be the same as the `name`.
  late final pulumi.Output<String> displayName;

  /// The name or UUID for this Management Group, which needs to be unique across your tenant. A new UUID will be generated if not provided. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// The ID of the Parent Management Group.
  late final pulumi.Output<String> parentManagementGroupId;

  /// A list of Subscription GUIDs which should be assigned to the Management Group.
  ///
  /// &gt; **Note:** To clear all Subscriptions from the Management Group set `subscriptionIds` to an empty list
  late final pulumi.Output<List<String>> subscriptionIds;

  /// The Management Group ID with the Tenant ID prefix.
  late final pulumi.Output<String> tenantScopedId;

  /// Creates a new [ManagementGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ManagementGroup]. {@macro pulumi_managementgroups_management_group_management_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ManagementGroup(
    String name, {
    ManagementGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:managementgroups/managementGroup:ManagementGroup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
       ) {
    displayName = registerOutput<String>('displayName');
    this.name = registerOutput<String>('name');
    parentManagementGroupId = registerOutput<String>('parentManagementGroupId');
    subscriptionIds = registerOutput<List<String>>(
      'subscriptionIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    tenantScopedId = registerOutput<String>('tenantScopedId');
  }

  /// Gets an existing [ManagementGroup] resource's state with the given [name] and [id].
  static ManagementGroup get(
    String name,
    pulumi.Input<String> id, {
    ManagementGroupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ManagementGroup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ManagementGroup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:managementgroups/managementGroup:ManagementGroup',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    displayName = registerOutput<String>('displayName');
    this.name = registerOutput<String>('name');
    parentManagementGroupId = registerOutput<String>('parentManagementGroupId');
    subscriptionIds = registerOutput<List<String>>(
      'subscriptionIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    tenantScopedId = registerOutput<String>('tenantScopedId');
  }

  /// Creates a typed reference to an existing [ManagementGroup] resource.
  ManagementGroup.reference(String urn)
    : super(
        'azure:managementgroups/managementGroup:ManagementGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    displayName = registerOutput<String>('displayName');
    name = registerOutput<String>('name');
    parentManagementGroupId = registerOutput<String>('parentManagementGroupId');
    subscriptionIds = registerOutput<List<String>>(
      'subscriptionIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    tenantScopedId = registerOutput<String>('tenantScopedId');
  }
}
