import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_event_hub_args.dart';
import 'endpoint_event_hub_state.dart';

/// Manages a Digital Twins Event Hub Endpoint.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
///
/// const example = new azure.core.ResourceGroup("example", {
///     name: "example_resources",
///     location: "West Europe",
/// });
/// const exampleInstance = new azure.digitaltwins.Instance("example", {
///     name: "example-DT",
///     resourceGroupName: example.name,
///     location: example.location,
/// });
/// const exampleEventHubNamespace = new azure.eventhub.EventHubNamespace("example", {
///     name: "example-eh-ns",
///     location: example.location,
///     resourceGroupName: example.name,
///     sku: "Standard",
/// });
/// const exampleEventHub = new azure.eventhub.EventHub("example", {
///     name: "example-eh",
///     namespaceId: exampleEventHubNamespace.id,
///     partitionCount: 2,
///     messageRetention: 1,
/// });
/// const exampleAuthorizationRule = new azure.eventhub.AuthorizationRule("example", {
///     name: "example-ar",
///     namespaceName: exampleEventHubNamespace.name,
///     eventhubName: exampleEventHub.name,
///     resourceGroupName: example.name,
///     listen: false,
///     send: true,
///     manage: false,
/// });
/// const exampleEndpointEventHub = new azure.digitaltwins.EndpointEventHub("example", {
///     name: "example-EH",
///     digitalTwinsId: exampleInstance.id,
///     eventhubPrimaryConnectionString: exampleAuthorizationRule.primaryConnectionString,
///     eventhubSecondaryConnectionString: exampleAuthorizationRule.secondaryConnectionString,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// example = azure.core.ResourceGroup("example",
///     name="example_resources",
///     location="West Europe")
/// example_instance = azure.digitaltwins.Instance("example",
///     name="example-DT",
///     resource_group_name=example.name,
///     location=example.location)
/// example_event_hub_namespace = azure.eventhub.EventHubNamespace("example",
///     name="example-eh-ns",
///     location=example.location,
///     resource_group_name=example.name,
///     sku="Standard")
/// example_event_hub = azure.eventhub.EventHub("example",
///     name="example-eh",
///     namespace_id=example_event_hub_namespace.id,
///     partition_count=2,
///     message_retention=1)
/// example_authorization_rule = azure.eventhub.AuthorizationRule("example",
///     name="example-ar",
///     namespace_name=example_event_hub_namespace.name,
///     eventhub_name=example_event_hub.name,
///     resource_group_name=example.name,
///     listen=False,
///     send=True,
///     manage=False)
/// example_endpoint_event_hub = azure.digitaltwins.EndpointEventHub("example",
///     name="example-EH",
///     digital_twins_id=example_instance.id,
///     eventhub_primary_connection_string=example_authorization_rule.primary_connection_string,
///     eventhub_secondary_connection_string=example_authorization_rule.secondary_connection_string)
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
///         Name = "example_resources",
///         Location = "West Europe",
///     });
///
///     var exampleInstance = new Azure.DigitalTwins.Instance("example", new()
///     {
///         Name = "example-DT",
///         ResourceGroupName = example.Name,
///         Location = example.Location,
///     });
///
///     var exampleEventHubNamespace = new Azure.EventHub.EventHubNamespace("example", new()
///     {
///         Name = "example-eh-ns",
///         Location = example.Location,
///         ResourceGroupName = example.Name,
///         Sku = "Standard",
///     });
///
///     var exampleEventHub = new Azure.EventHub.EventHub("example", new()
///     {
///         Name = "example-eh",
///         NamespaceId = exampleEventHubNamespace.Id,
///         PartitionCount = 2,
///         MessageRetention = 1,
///     });
///
///     var exampleAuthorizationRule = new Azure.EventHub.AuthorizationRule("example", new()
///     {
///         Name = "example-ar",
///         NamespaceName = exampleEventHubNamespace.Name,
///         EventhubName = exampleEventHub.Name,
///         ResourceGroupName = example.Name,
///         Listen = false,
///         Send = true,
///         Manage = false,
///     });
///
///     var exampleEndpointEventHub = new Azure.DigitalTwins.EndpointEventHub("example", new()
///     {
///         Name = "example-EH",
///         DigitalTwinsId = exampleInstance.Id,
///         EventhubPrimaryConnectionString = exampleAuthorizationRule.PrimaryConnectionString,
///         EventhubSecondaryConnectionString = exampleAuthorizationRule.SecondaryConnectionString,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/digitaltwins"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/eventhub"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := core.NewResourceGroup(ctx, "example", &core.ResourceGroupArgs{
/// 			Name:     pulumi.String("example_resources"),
/// 			Location: pulumi.String("West Europe"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleInstance, err := digitaltwins.NewInstance(ctx, "example", &digitaltwins.InstanceArgs{
/// 			Name:              pulumi.String("example-DT"),
/// 			ResourceGroupName: example.Name,
/// 			Location:          example.Location,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleEventHubNamespace, err := eventhub.NewEventHubNamespace(ctx, "example", &eventhub.EventHubNamespaceArgs{
/// 			Name:              pulumi.String("example-eh-ns"),
/// 			Location:          example.Location,
/// 			ResourceGroupName: example.Name,
/// 			Sku:               pulumi.String("Standard"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleEventHub, err := eventhub.NewEventHub(ctx, "example", &eventhub.EventHubArgs{
/// 			Name:             pulumi.String("example-eh"),
/// 			NamespaceId:      exampleEventHubNamespace.ID(),
/// 			PartitionCount:   pulumi.Int(2),
/// 			MessageRetention: pulumi.Int(1),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleAuthorizationRule, err := eventhub.NewAuthorizationRule(ctx, "example", &eventhub.AuthorizationRuleArgs{
/// 			Name:              pulumi.String("example-ar"),
/// 			NamespaceName:     exampleEventHubNamespace.Name,
/// 			EventhubName:      exampleEventHub.Name,
/// 			ResourceGroupName: example.Name,
/// 			Listen:            pulumi.Bool(false),
/// 			Send:              pulumi.Bool(true),
/// 			Manage:            pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitaltwins.NewEndpointEventHub(ctx, "example", &digitaltwins.EndpointEventHubArgs{
/// 			Name:                              pulumi.String("example-EH"),
/// 			DigitalTwinsId:                    exampleInstance.ID(),
/// 			EventhubPrimaryConnectionString:   exampleAuthorizationRule.PrimaryConnectionString,
/// 			EventhubSecondaryConnectionString: exampleAuthorizationRule.SecondaryConnectionString,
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
///   name     = "example_resources"
///   location = "West Europe"
/// }
/// resource "azure_digitaltwins_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example-DT"
///   resource_group_name = azure_core_resource_group.example.name
///   location            = azure_core_resource_group.example.location
/// }
/// resource "azure_eventhub_event_hub_namespace" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example-eh-ns"
///   location            = azure_core_resource_group.example.location
///   resource_group_name = azure_core_resource_group.example.name
///   sku                 = "Standard"
/// }
/// resource "azure_eventhub_event_hub" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name              = "example-eh"
///   namespace_id      = azure_eventhub_event_hub_namespace.example.id
///   partition_count   = 2
///   message_retention = 1
/// }
/// resource "azure_eventhub_authorization_rule" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example-ar"
///   namespace_name      = azure_eventhub_event_hub_namespace.example.name
///   eventhub_name       = azure_eventhub_event_hub.example.name
///   resource_group_name = azure_core_resource_group.example.name
///   listen              = false
///   send                = true
///   manage              = false
/// }
/// resource "azure_digitaltwins_endpoint_event_hub" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                                 = "example-EH"
///   digital_twins_id                     = azure_digitaltwins_instance.example.id
///   eventhub_primary_connection_string   = azure_eventhub_authorization_rule.example.primary_connection_string
///   eventhub_secondary_connection_string = azure_eventhub_authorization_rule.example.secondary_connection_string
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
/// import com.pulumi.azure.digitaltwins.Instance;
/// import com.pulumi.azure.digitaltwins.InstanceArgs;
/// import com.pulumi.azure.eventhub.EventHubNamespace;
/// import com.pulumi.azure.eventhub.EventHubNamespaceArgs;
/// import com.pulumi.azure.eventhub.EventHub;
/// import com.pulumi.azure.eventhub.EventHubArgs;
/// import com.pulumi.azure.eventhub.AuthorizationRule;
/// import com.pulumi.azure.eventhub.AuthorizationRuleArgs;
/// import com.pulumi.azure.digitaltwins.EndpointEventHub;
/// import com.pulumi.azure.digitaltwins.EndpointEventHubArgs;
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
///             .name("example_resources")
///             .location("West Europe")
///             .build());
///
///         var exampleInstance = new Instance("exampleInstance", InstanceArgs.builder()
///             .name("example-DT")
///             .resourceGroupName(example.name())
///             .location(example.location())
///             .build());
///
///         var exampleEventHubNamespace = new EventHubNamespace("exampleEventHubNamespace", EventHubNamespaceArgs.builder()
///             .name("example-eh-ns")
///             .location(example.location())
///             .resourceGroupName(example.name())
///             .sku("Standard")
///             .build());
///
///         var exampleEventHub = new EventHub("exampleEventHub", EventHubArgs.builder()
///             .name("example-eh")
///             .namespaceId(exampleEventHubNamespace.id())
///             .partitionCount(2)
///             .messageRetention(1)
///             .build());
///
///         var exampleAuthorizationRule = new AuthorizationRule("exampleAuthorizationRule", AuthorizationRuleArgs.builder()
///             .name("example-ar")
///             .namespaceName(exampleEventHubNamespace.name())
///             .eventhubName(exampleEventHub.name())
///             .resourceGroupName(example.name())
///             .listen(false)
///             .send(true)
///             .manage(false)
///             .build());
///
///         var exampleEndpointEventHub = new EndpointEventHub("exampleEndpointEventHub", EndpointEventHubArgs.builder()
///             .name("example-EH")
///             .digitalTwinsId(exampleInstance.id())
///             .eventhubPrimaryConnectionString(exampleAuthorizationRule.primaryConnectionString())
///             .eventhubSecondaryConnectionString(exampleAuthorizationRule.secondaryConnectionString())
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
///       name: example_resources
///       location: West Europe
///   exampleInstance:
///     type: azure:digitaltwins:Instance
///     name: example
///     properties:
///       name: example-DT
///       resourceGroupName: ${example.name}
///       location: ${example.location}
///   exampleEventHubNamespace:
///     type: azure:eventhub:EventHubNamespace
///     name: example
///     properties:
///       name: example-eh-ns
///       location: ${example.location}
///       resourceGroupName: ${example.name}
///       sku: Standard
///   exampleEventHub:
///     type: azure:eventhub:EventHub
///     name: example
///     properties:
///       name: example-eh
///       namespaceId: ${exampleEventHubNamespace.id}
///       partitionCount: 2
///       messageRetention: 1
///   exampleAuthorizationRule:
///     type: azure:eventhub:AuthorizationRule
///     name: example
///     properties:
///       name: example-ar
///       namespaceName: ${exampleEventHubNamespace.name}
///       eventhubName: ${exampleEventHub.name}
///       resourceGroupName: ${example.name}
///       listen: false
///       send: true
///       manage: false
///   exampleEndpointEventHub:
///     type: azure:digitaltwins:EndpointEventHub
///     name: example
///     properties:
///       name: example-EH
///       digitalTwinsId: ${exampleInstance.id}
///       eventhubPrimaryConnectionString: ${exampleAuthorizationRule.primaryConnectionString}
///       eventhubSecondaryConnectionString: ${exampleAuthorizationRule.secondaryConnectionString}
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Microsoft.DigitalTwins` - 2023-01-31
///
/// ## Import
///
/// Digital Twins Eventhub Endpoints can be imported using the `resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:digitaltwins/endpointEventHub:EndpointEventHub example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/group1/providers/Microsoft.DigitalTwins/digitalTwinsInstances/dt1/endpoints/ep1
/// ```
class EndpointEventHub extends pulumi.CustomResource {
  /// The storage secret of the dead-lettering, whose format is `https://&lt;storageAccountname&gt;.blob.core.windows.net/&lt;containerName&gt;?&lt;SASToken&gt;`. When an endpoint can't deliver an event within a certain time period or after trying to deliver the event a certain number of times, it can send the undelivered event to a storage account.
  late final pulumi.Output<String?> deadLetterStorageSecret;

  /// The resource ID of the Digital Twins Instance. Changing this forces a new Digital Twins Event Hub Endpoint to be created.
  late final pulumi.Output<String> digitalTwinsId;

  /// The primary connection string of the Event Hub Authorization Rule with a minimum of `send` permission.
  late final pulumi.Output<String> eventhubPrimaryConnectionString;

  /// The secondary connection string of the Event Hub Authorization Rule with a minimum of `send` permission.
  late final pulumi.Output<String> eventhubSecondaryConnectionString;

  /// The name which should be used for this Digital Twins Event Hub Endpoint. Changing this forces a new Digital Twins Event Hub Endpoint to be created.
  late final pulumi.Output<String> name;

  /// Creates a new [EndpointEventHub].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EndpointEventHub]. {@macro pulumi_digitaltwins_endpoint_event_hub_endpoint_event_hub_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EndpointEventHub(
    String name, {
    EndpointEventHubArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:digitaltwins/endpointEventHub:EndpointEventHub',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
         additionalSecretOutputs: const [
           'deadLetterStorageSecret',
           'eventhubPrimaryConnectionString',
           'eventhubSecondaryConnectionString',
         ],
       ) {
    deadLetterStorageSecret = registerOutput<String?>(
      'deadLetterStorageSecret',
      isSecret: true,
    );
    digitalTwinsId = registerOutput<String>('digitalTwinsId');
    eventhubPrimaryConnectionString = registerOutput<String>(
      'eventhubPrimaryConnectionString',
      isSecret: true,
    );
    eventhubSecondaryConnectionString = registerOutput<String>(
      'eventhubSecondaryConnectionString',
      isSecret: true,
    );
    this.name = registerOutput<String>('name');
  }

  /// Gets an existing [EndpointEventHub] resource's state with the given [name] and [id].
  static EndpointEventHub get(
    String name,
    pulumi.Input<String> id, {
    EndpointEventHubState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return EndpointEventHub._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  EndpointEventHub._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:digitaltwins/endpointEventHub:EndpointEventHub',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    deadLetterStorageSecret = registerOutput<String?>(
      'deadLetterStorageSecret',
      isSecret: true,
    );
    digitalTwinsId = registerOutput<String>('digitalTwinsId');
    eventhubPrimaryConnectionString = registerOutput<String>(
      'eventhubPrimaryConnectionString',
      isSecret: true,
    );
    eventhubSecondaryConnectionString = registerOutput<String>(
      'eventhubSecondaryConnectionString',
      isSecret: true,
    );
    this.name = registerOutput<String>('name');
  }

  /// Creates a typed reference to an existing [EndpointEventHub] resource.
  EndpointEventHub.reference(String urn)
    : super(
        'azure:digitaltwins/endpointEventHub:EndpointEventHub',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'deadLetterStorageSecret',
          'eventhubPrimaryConnectionString',
          'eventhubSecondaryConnectionString',
        ],
        isResourceReference: true,
      ) {
    deadLetterStorageSecret = registerOutput<String?>(
      'deadLetterStorageSecret',
      isSecret: true,
    );
    digitalTwinsId = registerOutput<String>('digitalTwinsId');
    eventhubPrimaryConnectionString = registerOutput<String>(
      'eventhubPrimaryConnectionString',
      isSecret: true,
    );
    eventhubSecondaryConnectionString = registerOutput<String>(
      'eventhubSecondaryConnectionString',
      isSecret: true,
    );
    name = registerOutput<String>('name');
  }
}
