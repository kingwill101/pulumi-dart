import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_provider_aad_args.dart';
import 'identity_provider_aad_state.dart';

/// Manages an API Management AAD Identity Provider.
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
///     location: "West Europe",
/// });
/// const exampleService = new azure.apimanagement.Service("example", {
///     name: "example-apim",
///     location: example.location,
///     resourceGroupName: example.name,
///     publisherName: "My Company",
///     publisherEmail: "company@mycompany.io",
///     skuName: "Developer_1",
/// });
/// const exampleIdentityProviderAad = new azure.apimanagement.IdentityProviderAad("example", {
///     resourceGroupName: example.name,
///     apiManagementName: exampleService.name,
///     clientId: "00000000-0000-0000-0000-000000000000",
///     clientSecret: "00000000000000000000000000000000",
///     allowedTenants: ["00000000-0000-0000-0000-000000000000"],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// example = azure.core.ResourceGroup("example",
///     name="example-resources",
///     location="West Europe")
/// example_service = azure.apimanagement.Service("example",
///     name="example-apim",
///     location=example.location,
///     resource_group_name=example.name,
///     publisher_name="My Company",
///     publisher_email="company@mycompany.io",
///     sku_name="Developer_1")
/// example_identity_provider_aad = azure.apimanagement.IdentityProviderAad("example",
///     resource_group_name=example.name,
///     api_management_name=example_service.name,
///     client_id="00000000-0000-0000-0000-000000000000",
///     client_secret="00000000000000000000000000000000",
///     allowed_tenants=["00000000-0000-0000-0000-000000000000"])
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
///         Location = "West Europe",
///     });
///
///     var exampleService = new Azure.ApiManagement.Service("example", new()
///     {
///         Name = "example-apim",
///         Location = example.Location,
///         ResourceGroupName = example.Name,
///         PublisherName = "My Company",
///         PublisherEmail = "company@mycompany.io",
///         SkuName = "Developer_1",
///     });
///
///     var exampleIdentityProviderAad = new Azure.ApiManagement.IdentityProviderAad("example", new()
///     {
///         ResourceGroupName = example.Name,
///         ApiManagementName = exampleService.Name,
///         ClientId = "00000000-0000-0000-0000-000000000000",
///         ClientSecret = "00000000000000000000000000000000",
///         AllowedTenants = new[]
///         {
///             "00000000-0000-0000-0000-000000000000",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/apimanagement"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := core.NewResourceGroup(ctx, "example", &core.ResourceGroupArgs{
/// 			Name:     pulumi.String("example-resources"),
/// 			Location: pulumi.String("West Europe"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleService, err := apimanagement.NewService(ctx, "example", &apimanagement.ServiceArgs{
/// 			Name:              pulumi.String("example-apim"),
/// 			Location:          example.Location,
/// 			ResourceGroupName: example.Name,
/// 			PublisherName:     pulumi.String("My Company"),
/// 			PublisherEmail:    pulumi.String("company@mycompany.io"),
/// 			SkuName:           pulumi.String("Developer_1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = apimanagement.NewIdentityProviderAad(ctx, "example", &apimanagement.IdentityProviderAadArgs{
/// 			ResourceGroupName: example.Name,
/// 			ApiManagementName: exampleService.Name,
/// 			ClientId:          pulumi.String("00000000-0000-0000-0000-000000000000"),
/// 			ClientSecret:      pulumi.String("00000000000000000000000000000000"),
/// 			AllowedTenants: pulumi.StringArray{
/// 				pulumi.String("00000000-0000-0000-0000-000000000000"),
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
/// resource "azure_core_resource_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name     = "example-resources"
///   location = "West Europe"
/// }
/// resource "azure_apimanagement_service" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "example-apim"
///   location            = azure_core_resource_group.example.location
///   resource_group_name = azure_core_resource_group.example.name
///   publisher_name      = "My Company"
///   publisher_email     = "company@mycompany.io"
///   sku_name            = "Developer_1"
/// }
/// resource "azure_apimanagement_identity_provider_aad" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   resource_group_name = azure_core_resource_group.example.name
///   api_management_name = azure_apimanagement_service.example.name
///   client_id           = "00000000-0000-0000-0000-000000000000"
///   client_secret       = "00000000000000000000000000000000"
///   allowed_tenants     = ["00000000-0000-0000-0000-000000000000"]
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
/// import com.pulumi.azure.apimanagement.Service;
/// import com.pulumi.azure.apimanagement.ServiceArgs;
/// import com.pulumi.azure.apimanagement.IdentityProviderAad;
/// import com.pulumi.azure.apimanagement.IdentityProviderAadArgs;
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
///             .location("West Europe")
///             .build());
///
///         var exampleService = new Service("exampleService", ServiceArgs.builder()
///             .name("example-apim")
///             .location(example.location())
///             .resourceGroupName(example.name())
///             .publisherName("My Company")
///             .publisherEmail("company@mycompany.io")
///             .skuName("Developer_1")
///             .build());
///
///         var exampleIdentityProviderAad = new IdentityProviderAad("exampleIdentityProviderAad", IdentityProviderAadArgs.builder()
///             .resourceGroupName(example.name())
///             .apiManagementName(exampleService.name())
///             .clientId("00000000-0000-0000-0000-000000000000")
///             .clientSecret("00000000000000000000000000000000")
///             .allowedTenants("00000000-0000-0000-0000-000000000000")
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
///       location: West Europe
///   exampleService:
///     type: azure:apimanagement:Service
///     name: example
///     properties:
///       name: example-apim
///       location: ${example.location}
///       resourceGroupName: ${example.name}
///       publisherName: My Company
///       publisherEmail: company@mycompany.io
///       skuName: Developer_1
///   exampleIdentityProviderAad:
///     type: azure:apimanagement:IdentityProviderAad
///     name: example
///     properties:
///       resourceGroupName: ${example.name}
///       apiManagementName: ${exampleService.name}
///       clientId: 00000000-0000-0000-0000-000000000000
///       clientSecret: '00000000000000000000000000000000'
///       allowedTenants:
///         - 00000000-0000-0000-0000-000000000000
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Microsoft.ApiManagement` - 2022-08-01
///
/// ## Import
///
/// API Management AAD Identity Provider can be imported using the `resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:apimanagement/identityProviderAad:IdentityProviderAad example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/mygroup1/providers/Microsoft.ApiManagement/service/instance1/identityProviders/aad
/// ```
class IdentityProviderAad extends pulumi.CustomResource {
  /// List of allowed AAD Tenants.
  late final pulumi.Output<List<String>> allowedTenants;

  /// The Name of the API Management Service where this AAD Identity Provider should be created. Changing this forces a new resource to be created.
  late final pulumi.Output<String> apiManagementName;

  /// Client Id of the Application in the AAD Identity Provider.
  late final pulumi.Output<String> clientId;

  /// The client library to be used in the AAD Identity Provider.
  late final pulumi.Output<String?> clientLibrary;

  /// Client secret of the Application in the AAD Identity Provider.
  late final pulumi.Output<String> clientSecret;

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  late final pulumi.Output<String> resourceGroupName;

  /// The AAD Tenant to use instead of Common when logging into Active Directory.
  late final pulumi.Output<String?> signinTenant;

  /// Creates a new [IdentityProviderAad].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [IdentityProviderAad]. {@macro pulumi_apimanagement_identity_provider_aad_identity_provider_aad_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  IdentityProviderAad(
    String name, {
    IdentityProviderAadArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:apimanagement/identityProviderAad:IdentityProviderAad',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
         additionalSecretOutputs: const ['clientSecret'],
       ) {
    allowedTenants = registerOutput<List<String>>(
      'allowedTenants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    apiManagementName = registerOutput<String>('apiManagementName');
    clientId = registerOutput<String>('clientId');
    clientLibrary = registerOutput<String?>('clientLibrary');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    resourceGroupName = registerOutput<String>('resourceGroupName');
    signinTenant = registerOutput<String?>('signinTenant');
  }

  /// Gets an existing [IdentityProviderAad] resource's state with the given [name] and [id].
  static IdentityProviderAad get(
    String name,
    pulumi.Input<String> id, {
    IdentityProviderAadState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return IdentityProviderAad._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  IdentityProviderAad._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:apimanagement/identityProviderAad:IdentityProviderAad',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    allowedTenants = registerOutput<List<String>>(
      'allowedTenants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    apiManagementName = registerOutput<String>('apiManagementName');
    clientId = registerOutput<String>('clientId');
    clientLibrary = registerOutput<String?>('clientLibrary');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    resourceGroupName = registerOutput<String>('resourceGroupName');
    signinTenant = registerOutput<String?>('signinTenant');
  }

  /// Creates a typed reference to an existing [IdentityProviderAad] resource.
  IdentityProviderAad.reference(String urn)
    : super(
        'azure:apimanagement/identityProviderAad:IdentityProviderAad',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['clientSecret'],
        isResourceReference: true,
      ) {
    allowedTenants = registerOutput<List<String>>(
      'allowedTenants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    apiManagementName = registerOutput<String>('apiManagementName');
    clientId = registerOutput<String>('clientId');
    clientLibrary = registerOutput<String?>('clientLibrary');
    clientSecret = registerOutput<String>('clientSecret', isSecret: true);
    resourceGroupName = registerOutput<String>('resourceGroupName');
    signinTenant = registerOutput<String?>('signinTenant');
  }
}
