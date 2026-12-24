import 'package:pulumi/pulumi.dart' as pulumi;

import 'healthbot_args.dart';
import 'healthbot_state.dart';

/// Manages a Healthbot Service.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
///
/// const example = new azure.core.ResourceGroup("example", {
///     name: "example-healthbot",
///     location: "West Europe",
/// });
/// const exampleHealthbot = new azure.bot.Healthbot("example", {
///     name: "example-bot",
///     resourceGroupName: example.name,
///     location: example.location,
///     skuName: "F0",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// example = azure.core.ResourceGroup("example",
///     name="example-healthbot",
///     location="West Europe")
/// example_healthbot = azure.bot.Healthbot("example",
///     name="example-bot",
///     resource_group_name=example.name,
///     location=example.location,
///     sku_name="F0")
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
///         Name = "example-healthbot",
///         Location = "West Europe",
///     });
///
///     var exampleHealthbot = new Azure.Bot.Healthbot("example", new()
///     {
///         Name = "example-bot",
///         ResourceGroupName = example.Name,
///         Location = example.Location,
///         SkuName = "F0",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/bot"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := core.NewResourceGroup(ctx, "example", &core.ResourceGroupArgs{
/// 			Name:     pulumi.String("example-healthbot"),
/// 			Location: pulumi.String("West Europe"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = bot.NewHealthbot(ctx, "example", &bot.HealthbotArgs{
/// 			Name:              pulumi.String("example-bot"),
/// 			ResourceGroupName: example.Name,
/// 			Location:          example.Location,
/// 			SkuName:           pulumi.String("F0"),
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
///   name     = "example-healthbot"
///   location = "West Europe"
/// }
/// resource "azure_bot_healthbot" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example-bot"
///   resource_group_name = azure_core_resource_group.example.name
///   location            = azure_core_resource_group.example.location
///   sku_name            = "F0"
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
/// import com.pulumi.azure.bot.Healthbot;
/// import com.pulumi.azure.bot.HealthbotArgs;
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
///             .name("example-healthbot")
///             .location("West Europe")
///             .build());
///
///         var exampleHealthbot = new Healthbot("exampleHealthbot", HealthbotArgs.builder()
///             .name("example-bot")
///             .resourceGroupName(example.name())
///             .location(example.location())
///             .skuName("F0")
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
///       name: example-healthbot
///       location: West Europe
///   exampleHealthbot:
///     type: azure:bot:Healthbot
///     name: example
///     properties:
///       name: example-bot
///       resourceGroupName: ${example.name}
///       location: ${example.location}
///       skuName: F0
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Microsoft.HealthBot` - 2025-05-25
///
/// ## Import
///
/// Healthbot Service can be imported using the `resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:bot/healthbot:Healthbot example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/group1/providers/Microsoft.HealthBot/healthBots/bot1
/// ```
class Healthbot extends pulumi.CustomResource {
  /// The management portal url.
  late final pulumi.Output<String> botManagementPortalUrl;

  /// Specifies The Azure Region where the resource exists. Changing this force a new resource to be created.
  late final pulumi.Output<String> location;

  /// Specifies The name of the Healthbot Service resource. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// Specifies The name of the Resource Group in which to create the Healthbot Service. changing this forces a new resource to be created.
  late final pulumi.Output<String> resourceGroupName;

  /// The name which should be used for the SKU of the service. Possible values are `C0`, `C1`, `F0`, `PES` and `S1`.
  ///
  /// &gt; **Note:** Downgrading to `F0` forces a new resource to be created.
  late final pulumi.Output<String> skuName;

  /// A mapping of tags which should be assigned to the service.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Creates a new [Healthbot].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Healthbot]. {@macro pulumi_bot_healthbot_healthbot_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Healthbot(
    String name, {
    HealthbotArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:bot/healthbot:Healthbot',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
       ) {
    botManagementPortalUrl = registerOutput<String>('botManagementPortalUrl');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    skuName = registerOutput<String>('skuName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [Healthbot] resource's state with the given [name] and [id].
  static Healthbot get(
    String name,
    pulumi.Input<String> id, {
    HealthbotState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Healthbot._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Healthbot._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:bot/healthbot:Healthbot',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    botManagementPortalUrl = registerOutput<String>('botManagementPortalUrl');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    skuName = registerOutput<String>('skuName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [Healthbot] resource.
  Healthbot.reference(String urn)
    : super(
        'azure:bot/healthbot:Healthbot',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    botManagementPortalUrl = registerOutput<String>('botManagementPortalUrl');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    resourceGroupName = registerOutput<String>('resourceGroupName');
    skuName = registerOutput<String>('skuName');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
