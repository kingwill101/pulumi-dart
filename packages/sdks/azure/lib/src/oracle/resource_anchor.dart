import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_anchor_args.dart';
import 'resource_anchor_state.dart';

/// Manages an Oracle Resource Anchor.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
///
/// const example = new azure.core.ResourceGroup("example", {
///     name: "example-resources",
///     location: "eastus",
/// });
/// const exampleResourceAnchor = new azure.oracle.ResourceAnchor("example", {
///     name: "example",
///     resourceGroupName: example.name,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// example = azure.core.ResourceGroup("example",
///     name="example-resources",
///     location="eastus")
/// example_resource_anchor = azure.oracle.ResourceAnchor("example",
///     name="example",
///     resource_group_name=example.name)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Azure = Pulumi.Azure;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Azure.Core.ResourceGroup("example", new()
///     {
///         Name = "example-resources",
///         Location = "eastus",
///     });
///
///     var exampleResourceAnchor = new Azure.Oracle.ResourceAnchor("example", new()
///     {
///         Name = "example",
///         ResourceGroupName = example.Name,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/oracle"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := core.NewResourceGroup(ctx, "example", &core.ResourceGroupArgs{
/// 			Name:     pulumi.String("example-resources"),
/// 			Location: pulumi.String("eastus"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = oracle.NewResourceAnchor(ctx, "example", &oracle.ResourceAnchorArgs{
/// 			Name:              pulumi.String("example"),
/// 			ResourceGroupName: example.Name,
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
/// resource "azure_core_resource_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name     = "example-resources"
///   location = "eastus"
/// }
/// resource "azure_oracle_resource_anchor" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example"
///   resource_group_name = azure_core_resource_group.example.name
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azure.core.ResourceGroup;
/// import com.pulumi.azure.core.ResourceGroupArgs;
/// import com.pulumi.azure.oracle.ResourceAnchor;
/// import com.pulumi.azure.oracle.ResourceAnchorArgs;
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
///         var example = new ResourceGroup("example", ResourceGroupArgs.builder()
///             .name("example-resources")
///             .location("eastus")
///             .build());
///
///         var exampleResourceAnchor = new ResourceAnchor("exampleResourceAnchor", ResourceAnchorArgs.builder()
///             .name("example")
///             .resourceGroupName(example.name())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: azure:core:ResourceGroup
///     properties:
///       name: example-resources
///       location: eastus
///   exampleResourceAnchor:
///     type: azure:oracle:ResourceAnchor
///     name: example
///     properties:
///       name: example
///       resourceGroupName: ${example.name}
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Oracle.Database` - 2025-09-01
///
/// ## Import
///
/// Oracle Resource Anchors can be imported using the `resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:oracle/resourceAnchor:ResourceAnchor example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/group1/providers/Oracle.Database/resourceAnchors/example
/// ```
class ResourceAnchor extends pulumi.CustomResource {
  /// Oracle Cloud Infrastructure compartment [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) which was created or linked by customer with Resource Anchor.
  late final pulumi.Output<String> linkedCompartmentId;

  /// The Azure Region where the Oracle Resource Anchor exists.
  late final pulumi.Output<String> location;

  /// The name which should be used for this Oracle Resource Anchor. Changing this forces a new Oracle Resource Anchor to be created.
  late final pulumi.Output<String> name;

  /// The name of the Resource Group where the Oracle Resource Anchor should exist. Changing this forces a new Oracle Resource Anchor to be created.
  late final pulumi.Output<String> resourceGroupName;

  /// A mapping of tags which should be assigned to the Oracle Resource Anchor.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Creates a new [ResourceAnchor].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ResourceAnchor]. {@macro pulumi_oracle_resource_anchor_resource_anchor_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ResourceAnchor(
    String name, {
    ResourceAnchorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:oracle/resourceAnchor:ResourceAnchor',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
       ) {
    linkedCompartmentId = registerOutput<String>('linkedCompartmentId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [ResourceAnchor] resource's state with the given [name] and [id].
  static ResourceAnchor get(
    String name,
    pulumi.Input<String> id, {
    ResourceAnchorState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ResourceAnchor._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ResourceAnchor._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:oracle/resourceAnchor:ResourceAnchor',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    linkedCompartmentId = registerOutput<String>('linkedCompartmentId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [ResourceAnchor] resource.
  ResourceAnchor.reference(String urn)
    : super(
        'azure:oracle/resourceAnchor:ResourceAnchor',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    linkedCompartmentId = registerOutput<String>('linkedCompartmentId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
