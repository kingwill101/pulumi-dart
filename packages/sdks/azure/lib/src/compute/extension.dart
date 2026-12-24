import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_args.dart';
import 'extension_protected_settings_from_key_vault.dart';
import 'extension_state.dart';

/// Manages a Virtual Machine Extension to provide post deployment configuration
/// and run automated tasks.
///
/// &gt; **Note:** Custom Script Extensions for Linux & Windows require that the `commandToExecute` returns a `0` exit code to be classified as successfully deployed. You can achieve this by appending `exit 0` to the end of your `commandToExecute`.
///
/// &gt; **Note:** Custom Script Extensions require that the Azure Virtual Machine Guest Agent is running on the Virtual Machine.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
/// import * as std from "@pulumi/std";
///
/// const example = new azure.core.ResourceGroup("example", {
///     name: "example-resources",
///     location: "West Europe",
/// });
/// const exampleVirtualNetwork = new azure.network.VirtualNetwork("example", {
///     name: "acctvn",
///     addressSpaces: ["10.0.0.0/16"],
///     location: example.location,
///     resourceGroupName: example.name,
/// });
/// const exampleSubnet = new azure.network.Subnet("example", {
///     name: "acctsub",
///     resourceGroupName: example.name,
///     virtualNetworkName: exampleVirtualNetwork.name,
///     addressPrefixes: ["10.0.2.0/24"],
/// });
/// const exampleNetworkInterface = new azure.network.NetworkInterface("example", {
///     name: "acctni",
///     location: example.location,
///     resourceGroupName: example.name,
///     ipConfigurations: [{
///         name: "testconfiguration1",
///         subnetId: exampleSubnet.id,
///         privateIpAddressAllocation: "Dynamic",
///     }],
/// });
/// const exampleLinuxVirtualMachine = new azure.compute.LinuxVirtualMachine("example", {
///     name: "example-machine",
///     resourceGroupName: example.name,
///     location: example.location,
///     size: "Standard_D4_v5",
///     adminUsername: "adminuser",
///     networkInterfaceIds: [exampleNetworkInterface.id],
///     adminSshKeys: [{
///         username: "adminuser",
///         publicKey: std.file({
///             input: "~/.ssh/id_rsa.pub",
///         }).then(invoke => invoke.result),
///     }],
///     osDisk: {
///         caching: "ReadWrite",
///         storageAccountType: "Standard_LRS",
///     },
///     sourceImageReference: {
///         publisher: "Canonical",
///         offer: "0001-com-ubuntu-server-jammy",
///         sku: "22_04-lts",
///         version: "latest",
///     },
/// });
/// const exampleExtension = new azure.compute.Extension("example", {
///     name: "hostname",
///     virtualMachineId: exampleLinuxVirtualMachine.id,
///     publisher: "Microsoft.Azure.Extensions",
///     type: "CustomScript",
///     typeHandlerVersion: "2.0",
///     settings: ` {
///   \\"commandToExecute\\": \\"hostname && uptime\\"
///  }
/// `,
///     tags: {
///         environment: "Production",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
/// import pulumi_std as std
///
/// example = azure.core.ResourceGroup("example",
///     name="example-resources",
///     location="West Europe")
/// example_virtual_network = azure.network.VirtualNetwork("example",
///     name="acctvn",
///     address_spaces=["10.0.0.0/16"],
///     location=example.location,
///     resource_group_name=example.name)
/// example_subnet = azure.network.Subnet("example",
///     name="acctsub",
///     resource_group_name=example.name,
///     virtual_network_name=example_virtual_network.name,
///     address_prefixes=["10.0.2.0/24"])
/// example_network_interface = azure.network.NetworkInterface("example",
///     name="acctni",
///     location=example.location,
///     resource_group_name=example.name,
///     ip_configurations=[{
///         "name": "testconfiguration1",
///         "subnet_id": example_subnet.id,
///         "private_ip_address_allocation": "Dynamic",
///     }])
/// example_linux_virtual_machine = azure.compute.LinuxVirtualMachine("example",
///     name="example-machine",
///     resource_group_name=example.name,
///     location=example.location,
///     size="Standard_D4_v5",
///     admin_username="adminuser",
///     network_interface_ids=[example_network_interface.id],
///     admin_ssh_keys=[{
///         "username": "adminuser",
///         "public_key": std.file(input="~/.ssh/id_rsa.pub").result,
///     }],
///     os_disk={
///         "caching": "ReadWrite",
///         "storage_account_type": "Standard_LRS",
///     },
///     source_image_reference={
///         "publisher": "Canonical",
///         "offer": "0001-com-ubuntu-server-jammy",
///         "sku": "22_04-lts",
///         "version": "latest",
///     })
/// example_extension = azure.compute.Extension("example",
///     name="hostname",
///     virtual_machine_id=example_linux_virtual_machine.id,
///     publisher="Microsoft.Azure.Extensions",
///     type="CustomScript",
///     type_handler_version="2.0",
///     settings=""" {
///   \"commandToExecute\": \"hostname && uptime\"
///  }
/// """,
///     tags={
///         "environment": "Production",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Azure = Pulumi.Azure;
/// using Std = Pulumi.Std;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Azure.Core.ResourceGroup("example", new()
///     {
///         Name = "example-resources",
///         Location = "West Europe",
///     });
///
///     var exampleVirtualNetwork = new Azure.Network.VirtualNetwork("example", new()
///     {
///         Name = "acctvn",
///         AddressSpaces = new[]
///         {
///             "10.0.0.0/16",
///         },
///         Location = example.Location,
///         ResourceGroupName = example.Name,
///     });
///
///     var exampleSubnet = new Azure.Network.Subnet("example", new()
///     {
///         Name = "acctsub",
///         ResourceGroupName = example.Name,
///         VirtualNetworkName = exampleVirtualNetwork.Name,
///         AddressPrefixes = new[]
///         {
///             "10.0.2.0/24",
///         },
///     });
///
///     var exampleNetworkInterface = new Azure.Network.NetworkInterface("example", new()
///     {
///         Name = "acctni",
///         Location = example.Location,
///         ResourceGroupName = example.Name,
///         IpConfigurations = new[]
///         {
///             new Azure.Network.Inputs.NetworkInterfaceIpConfigurationArgs
///             {
///                 Name = "testconfiguration1",
///                 SubnetId = exampleSubnet.Id,
///                 PrivateIpAddressAllocation = "Dynamic",
///             },
///         },
///     });
///
///     var exampleLinuxVirtualMachine = new Azure.Compute.LinuxVirtualMachine("example", new()
///     {
///         Name = "example-machine",
///         ResourceGroupName = example.Name,
///         Location = example.Location,
///         Size = "Standard_D4_v5",
///         AdminUsername = "adminuser",
///         NetworkInterfaceIds = new[]
///         {
///             exampleNetworkInterface.Id,
///         },
///         AdminSshKeys = new[]
///         {
///             new Azure.Compute.Inputs.LinuxVirtualMachineAdminSshKeyArgs
///             {
///                 Username = "adminuser",
///                 PublicKey = Std.File.Invoke(new()
///                 {
///                     Input = "~/.ssh/id_rsa.pub",
///                 }).Apply(invoke => invoke.Result),
///             },
///         },
///         OsDisk = new Azure.Compute.Inputs.LinuxVirtualMachineOsDiskArgs
///         {
///             Caching = "ReadWrite",
///             StorageAccountType = "Standard_LRS",
///         },
///         SourceImageReference = new Azure.Compute.Inputs.LinuxVirtualMachineSourceImageReferenceArgs
///         {
///             Publisher = "Canonical",
///             Offer = "0001-com-ubuntu-server-jammy",
///             Sku = "22_04-lts",
///             Version = "latest",
///         },
///     });
///
///     var exampleExtension = new Azure.Compute.Extension("example", new()
///     {
///         Name = "hostname",
///         VirtualMachineId = exampleLinuxVirtualMachine.Id,
///         Publisher = "Microsoft.Azure.Extensions",
///         Type = "CustomScript",
///         TypeHandlerVersion = "2.0",
///         Settings = @" {
///   \""commandToExecute\"": \""hostname && uptime\""
///  }
/// ",
///         Tags =
///         {
///             { "environment", "Production" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/compute"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/core"
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/network"
/// 	"github.com/pulumi/pulumi-std/sdk/go/std"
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
/// 		exampleVirtualNetwork, err := network.NewVirtualNetwork(ctx, "example", &network.VirtualNetworkArgs{
/// 			Name: pulumi.String("acctvn"),
/// 			AddressSpaces: pulumi.StringArray{
/// 				pulumi.String("10.0.0.0/16"),
/// 			},
/// 			Location:          example.Location,
/// 			ResourceGroupName: example.Name,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleSubnet, err := network.NewSubnet(ctx, "example", &network.SubnetArgs{
/// 			Name:               pulumi.String("acctsub"),
/// 			ResourceGroupName:  example.Name,
/// 			VirtualNetworkName: exampleVirtualNetwork.Name,
/// 			AddressPrefixes: pulumi.StringArray{
/// 				pulumi.String("10.0.2.0/24"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleNetworkInterface, err := network.NewNetworkInterface(ctx, "example", &network.NetworkInterfaceArgs{
/// 			Name:              pulumi.String("acctni"),
/// 			Location:          example.Location,
/// 			ResourceGroupName: example.Name,
/// 			IpConfigurations: network.NetworkInterfaceIpConfigurationArray{
/// 				&network.NetworkInterfaceIpConfigurationArgs{
/// 					Name:                       pulumi.String("testconfiguration1"),
/// 					SubnetId:                   exampleSubnet.ID(),
/// 					PrivateIpAddressAllocation: pulumi.String("Dynamic"),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		invokeFile, err := std.File(ctx, &std.FileArgs{
/// 			Input: "~/.ssh/id_rsa.pub",
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleLinuxVirtualMachine, err := compute.NewLinuxVirtualMachine(ctx, "example", &compute.LinuxVirtualMachineArgs{
/// 			Name:              pulumi.String("example-machine"),
/// 			ResourceGroupName: example.Name,
/// 			Location:          example.Location,
/// 			Size:              pulumi.String("Standard_D4_v5"),
/// 			AdminUsername:     pulumi.String("adminuser"),
/// 			NetworkInterfaceIds: pulumi.StringArray{
/// 				exampleNetworkInterface.ID(),
/// 			},
/// 			AdminSshKeys: compute.LinuxVirtualMachineAdminSshKeyArray{
/// 				&compute.LinuxVirtualMachineAdminSshKeyArgs{
/// 					Username:  pulumi.String("adminuser"),
/// 					PublicKey: pulumi.String(invokeFile.Result),
/// 				},
/// 			},
/// 			OsDisk: &compute.LinuxVirtualMachineOsDiskArgs{
/// 				Caching:            pulumi.String("ReadWrite"),
/// 				StorageAccountType: pulumi.String("Standard_LRS"),
/// 			},
/// 			SourceImageReference: &compute.LinuxVirtualMachineSourceImageReferenceArgs{
/// 				Publisher: pulumi.String("Canonical"),
/// 				Offer:     pulumi.String("0001-com-ubuntu-server-jammy"),
/// 				Sku:       pulumi.String("22_04-lts"),
/// 				Version:   pulumi.String("latest"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewExtension(ctx, "example", &compute.ExtensionArgs{
/// 			Name:               pulumi.String("hostname"),
/// 			VirtualMachineId:   exampleLinuxVirtualMachine.ID(),
/// 			Publisher:          pulumi.String("Microsoft.Azure.Extensions"),
/// 			Type:               pulumi.String("CustomScript"),
/// 			TypeHandlerVersion: pulumi.String("2.0"),
/// 			Settings:           pulumi.String(" {\n  \\\"commandToExecute\\\": \\\"hostname && uptime\\\"\n }\n"),
/// 			Tags: pulumi.StringMap{
/// 				"environment": pulumi.String("Production"),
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
///     std = {
///       source = "pulumi/std"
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
/// resource "azure_network_virtual_network" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "acctvn"
///   address_spaces      = ["10.0.0.0/16"]
///   location            = azure_core_resource_group.example.location
///   resource_group_name = azure_core_resource_group.example.name
/// }
/// resource "azure_network_subnet" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                 = "acctsub"
///   resource_group_name  = azure_core_resource_group.example.name
///   virtual_network_name = azure_network_virtual_network.example.name
///   address_prefixes     = ["10.0.2.0/24"]
/// }
/// resource "azure_network_network_interface" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "acctni"
///   location            = azure_core_resource_group.example.location
///   resource_group_name = azure_core_resource_group.example.name
///   ip_configurations {
///     name                          = "testconfiguration1"
///     subnet_id                     = azure_network_subnet.example.id
///     private_ip_address_allocation = "Dynamic"
///   }
/// }
/// resource "azure_compute_linux_virtual_machine" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                  = "example-machine"
///   resource_group_name   = azure_core_resource_group.example.name
///   location              = azure_core_resource_group.example.location
///   size                  = "Standard_D4_v5"
///   admin_username        = "adminuser"
///   network_interface_ids = [azure_network_network_interface.example.id]
///   admin_ssh_keys {
///     username   = "adminuser"
///     public_key = file("~/.ssh/id_rsa.pub")
///   }
///   os_disk = {
///     caching              = "ReadWrite"
///     storage_account_type = "Standard_LRS"
///   }
///   source_image_reference = {
///     publisher = "Canonical"
///     offer     = "0001-com-ubuntu-server-jammy"
///     sku       = "22_04-lts"
///     version   = "latest"
///   }
/// }
/// resource "azure_compute_extension" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                 = "hostname"
///   virtual_machine_id   = azure_compute_linux_virtual_machine.example.id
///   publisher            = "Microsoft.Azure.Extensions"
///   type                 = "CustomScript"
///   type_handler_version = "2.0"
///   settings             = <<SETTINGS
///  {
///   \"commandToExecute\": \"hostname && uptime\"
///  }
/// SETTINGS
///
///   tags = {
///     "environment" = "Production"
///   }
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
/// import com.pulumi.azure.network.VirtualNetwork;
/// import com.pulumi.azure.network.VirtualNetworkArgs;
/// import com.pulumi.azure.network.Subnet;
/// import com.pulumi.azure.network.SubnetArgs;
/// import com.pulumi.azure.network.NetworkInterface;
/// import com.pulumi.azure.network.NetworkInterfaceArgs;
/// import com.pulumi.azure.network.inputs.NetworkInterfaceIpConfigurationArgs;
/// import com.pulumi.azure.compute.LinuxVirtualMachine;
/// import com.pulumi.azure.compute.LinuxVirtualMachineArgs;
/// import com.pulumi.azure.compute.inputs.LinuxVirtualMachineAdminSshKeyArgs;
/// import com.pulumi.azure.compute.inputs.LinuxVirtualMachineOsDiskArgs;
/// import com.pulumi.azure.compute.inputs.LinuxVirtualMachineSourceImageReferenceArgs;
/// import com.pulumi.std.StdFunctions;
/// import com.pulumi.std.inputs.FileArgs;
/// import com.pulumi.azure.compute.Extension;
/// import com.pulumi.azure.compute.ExtensionArgs;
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
///         var exampleVirtualNetwork = new VirtualNetwork("exampleVirtualNetwork", VirtualNetworkArgs.builder()
///             .name("acctvn")
///             .addressSpaces("10.0.0.0/16")
///             .location(example.location())
///             .resourceGroupName(example.name())
///             .build());
///
///         var exampleSubnet = new Subnet("exampleSubnet", SubnetArgs.builder()
///             .name("acctsub")
///             .resourceGroupName(example.name())
///             .virtualNetworkName(exampleVirtualNetwork.name())
///             .addressPrefixes("10.0.2.0/24")
///             .build());
///
///         var exampleNetworkInterface = new NetworkInterface("exampleNetworkInterface", NetworkInterfaceArgs.builder()
///             .name("acctni")
///             .location(example.location())
///             .resourceGroupName(example.name())
///             .ipConfigurations(NetworkInterfaceIpConfigurationArgs.builder()
///                 .name("testconfiguration1")
///                 .subnetId(exampleSubnet.id())
///                 .privateIpAddressAllocation("Dynamic")
///                 .build())
///             .build());
///
///         var exampleLinuxVirtualMachine = new LinuxVirtualMachine("exampleLinuxVirtualMachine", LinuxVirtualMachineArgs.builder()
///             .name("example-machine")
///             .resourceGroupName(example.name())
///             .location(example.location())
///             .size("Standard_D4_v5")
///             .adminUsername("adminuser")
///             .networkInterfaceIds(exampleNetworkInterface.id())
///             .adminSshKeys(LinuxVirtualMachineAdminSshKeyArgs.builder()
///                 .username("adminuser")
///                 .publicKey(StdFunctions.file(FileArgs.builder()
///                     .input("~/.ssh/id_rsa.pub")
///                     .build()).result())
///                 .build())
///             .osDisk(LinuxVirtualMachineOsDiskArgs.builder()
///                 .caching("ReadWrite")
///                 .storageAccountType("Standard_LRS")
///                 .build())
///             .sourceImageReference(LinuxVirtualMachineSourceImageReferenceArgs.builder()
///                 .publisher("Canonical")
///                 .offer("0001-com-ubuntu-server-jammy")
///                 .sku("22_04-lts")
///                 .version("latest")
///                 .build())
///             .build());
///
///         var exampleExtension = new Extension("exampleExtension", ExtensionArgs.builder()
///             .name("hostname")
///             .virtualMachineId(exampleLinuxVirtualMachine.id())
///             .publisher("Microsoft.Azure.Extensions")
///             .type("CustomScript")
///             .typeHandlerVersion("2.0")
///             .settings("""
///  {
///   \"commandToExecute\": \"hostname && uptime\"
///  }
///             """)
///             .tags(Map.of("environment", "Production"))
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
///   exampleVirtualNetwork:
///     type: azure:network:VirtualNetwork
///     name: example
///     properties:
///       name: acctvn
///       addressSpaces:
///         - 10.0.0.0/16
///       location: ${example.location}
///       resourceGroupName: ${example.name}
///   exampleSubnet:
///     type: azure:network:Subnet
///     name: example
///     properties:
///       name: acctsub
///       resourceGroupName: ${example.name}
///       virtualNetworkName: ${exampleVirtualNetwork.name}
///       addressPrefixes:
///         - 10.0.2.0/24
///   exampleNetworkInterface:
///     type: azure:network:NetworkInterface
///     name: example
///     properties:
///       name: acctni
///       location: ${example.location}
///       resourceGroupName: ${example.name}
///       ipConfigurations:
///         - name: testconfiguration1
///           subnetId: ${exampleSubnet.id}
///           privateIpAddressAllocation: Dynamic
///   exampleLinuxVirtualMachine:
///     type: azure:compute:LinuxVirtualMachine
///     name: example
///     properties:
///       name: example-machine
///       resourceGroupName: ${example.name}
///       location: ${example.location}
///       size: Standard_D4_v5
///       adminUsername: adminuser
///       networkInterfaceIds:
///         - ${exampleNetworkInterface.id}
///       adminSshKeys:
///         - username: adminuser
///           publicKey:
///             fn::invoke:
///               function: std:file
///               arguments:
///                 input: ~/.ssh/id_rsa.pub
///               return: result
///       osDisk:
///         caching: ReadWrite
///         storageAccountType: Standard_LRS
///       sourceImageReference:
///         publisher: Canonical
///         offer: 0001-com-ubuntu-server-jammy
///         sku: 22_04-lts
///         version: latest
///   exampleExtension:
///     type: azure:compute:Extension
///     name: example
///     properties:
///       name: hostname
///       virtualMachineId: ${exampleLinuxVirtualMachine.id}
///       publisher: Microsoft.Azure.Extensions
///       type: CustomScript
///       typeHandlerVersion: '2.0'
///       settings: |2
///          {
///           \"commandToExecute\": \"hostname && uptime\"
///          }
///       tags:
///         environment: Production
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This resource uses the following Azure API Providers:
///
/// * `Microsoft.Compute` - 2024-03-01
///
/// ## Import
///
/// Virtual Machine Extensions can be imported using the `resource id`, e.g.
///
/// ```sh
/// $ pulumi import azure:compute/extension:Extension example /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/mygroup1/providers/Microsoft.Compute/virtualMachines/myVM/extensions/extensionName
/// ```
class Extension extends pulumi.CustomResource {
  /// Specifies if the platform deploys the latest minor version update to the `typeHandlerVersion` specified.
  late final pulumi.Output<bool?> autoUpgradeMinorVersion;

  /// Should the Extension be automatically updated whenever the Publisher releases a new version of this VM Extension?
  late final pulumi.Output<bool?> automaticUpgradeEnabled;

  /// Should failures from the extension be suppressed? Possible values are `true` or `false`. Defaults to `false`.
  ///
  /// &gt; **Note:** Operational failures such as not connecting to the VM will not be suppressed regardless of the `failureSuppressionEnabled` value.
  late final pulumi.Output<bool?> failureSuppressionEnabled;

  /// The name of the virtual machine extension peering. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// The protectedSettings passed to the extension, like settings, these are specified as a JSON object in a string.
  ///
  /// &gt; **Note:** Certain VM Extensions require that the keys in the `protectedSettings` block are case sensitive. If you're seeing unhelpful errors, please ensure the keys are consistent with how Azure is expecting them (for instance, for the `JsonADDomainExtension` extension, the keys are expected to be in `TitleCase`.)
  late final pulumi.Output<String?> protectedSettings;

  /// A `protectedSettingsFromKeyVault` block as defined below.
  ///
  /// &gt; **Note:** `protectedSettingsFromKeyVault` cannot be used with `protectedSettings`
  late final pulumi.Output<ExtensionProtectedSettingsFromKeyVault?>
  protectedSettingsFromKeyVault;

  /// Specifies the collection of extension names after which this extension needs to be provisioned.
  late final pulumi.Output<List<String>?> provisionAfterExtensions;

  /// The publisher of the extension, available publishers can be found by using the Azure CLI. Changing this forces a new resource to be created.
  late final pulumi.Output<String> publisher;

  /// The settings passed to the extension, these are specified as a JSON object in a string.
  ///
  /// &gt; **Note:** Certain VM Extensions require that the keys in the `settings` block are case sensitive. If you're seeing unhelpful errors, please ensure the keys are consistent with how Azure is expecting them (for instance, for the `JsonADDomainExtension` extension, the keys are expected to be in `TitleCase`.)
  late final pulumi.Output<String?> settings;

  /// A mapping of tags to assign to the resource.
  late final pulumi.Output<Map<String, String>?> tags;

  /// The type of extension, available types for a publisher can be found using the Azure CLI.
  ///
  /// &gt; **Note:** The `Publisher` and `Type` of Virtual Machine Extensions can be found using the Azure CLI, via:
  ///
  /// ```shell
  /// az vm extension image list --location westus -o table
  /// ```
  late final pulumi.Output<String> type;

  /// Specifies the version of the extension to use, available versions can be found using the Azure CLI.
  late final pulumi.Output<String> typeHandlerVersion;

  /// The ID of the Virtual Machine. Changing this forces a new resource to be created
  late final pulumi.Output<String> virtualMachineId;

  /// Creates a new [Extension].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Extension]. {@macro pulumi_compute_extension_extension_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Extension(
    String name, {
    ExtensionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:compute/extension:Extension',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.40.2').merge(options),
         additionalSecretOutputs: const ['protectedSettings'],
       ) {
    autoUpgradeMinorVersion = registerOutput<bool?>('autoUpgradeMinorVersion');
    automaticUpgradeEnabled = registerOutput<bool?>('automaticUpgradeEnabled');
    failureSuppressionEnabled = registerOutput<bool?>(
      'failureSuppressionEnabled',
    );
    this.name = registerOutput<String>('name');
    protectedSettings = registerOutput<String?>(
      'protectedSettings',
      isSecret: true,
    );
    protectedSettingsFromKeyVault =
        registerOutput<ExtensionProtectedSettingsFromKeyVault?>(
          'protectedSettingsFromKeyVault',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ExtensionProtectedSettingsFromKeyVault.fromMap,
          ),
        );
    provisionAfterExtensions = registerOutput<List<String>?>(
      'provisionAfterExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    publisher = registerOutput<String>('publisher');
    settings = registerOutput<String?>('settings');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    typeHandlerVersion = registerOutput<String>('typeHandlerVersion');
    virtualMachineId = registerOutput<String>('virtualMachineId');
  }

  /// Gets an existing [Extension] resource's state with the given [name] and [id].
  static Extension get(
    String name,
    pulumi.Input<String> id, {
    ExtensionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Extension._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Extension._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure:compute/extension:Extension',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    autoUpgradeMinorVersion = registerOutput<bool?>('autoUpgradeMinorVersion');
    automaticUpgradeEnabled = registerOutput<bool?>('automaticUpgradeEnabled');
    failureSuppressionEnabled = registerOutput<bool?>(
      'failureSuppressionEnabled',
    );
    this.name = registerOutput<String>('name');
    protectedSettings = registerOutput<String?>(
      'protectedSettings',
      isSecret: true,
    );
    protectedSettingsFromKeyVault =
        registerOutput<ExtensionProtectedSettingsFromKeyVault?>(
          'protectedSettingsFromKeyVault',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ExtensionProtectedSettingsFromKeyVault.fromMap,
          ),
        );
    provisionAfterExtensions = registerOutput<List<String>?>(
      'provisionAfterExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    publisher = registerOutput<String>('publisher');
    settings = registerOutput<String?>('settings');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    typeHandlerVersion = registerOutput<String>('typeHandlerVersion');
    virtualMachineId = registerOutput<String>('virtualMachineId');
  }

  /// Creates a typed reference to an existing [Extension] resource.
  Extension.reference(String urn)
    : super(
        'azure:compute/extension:Extension',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['protectedSettings'],
        isResourceReference: true,
      ) {
    autoUpgradeMinorVersion = registerOutput<bool?>('autoUpgradeMinorVersion');
    automaticUpgradeEnabled = registerOutput<bool?>('automaticUpgradeEnabled');
    failureSuppressionEnabled = registerOutput<bool?>(
      'failureSuppressionEnabled',
    );
    name = registerOutput<String>('name');
    protectedSettings = registerOutput<String?>(
      'protectedSettings',
      isSecret: true,
    );
    protectedSettingsFromKeyVault =
        registerOutput<ExtensionProtectedSettingsFromKeyVault?>(
          'protectedSettingsFromKeyVault',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            ExtensionProtectedSettingsFromKeyVault.fromMap,
          ),
        );
    provisionAfterExtensions = registerOutput<List<String>?>(
      'provisionAfterExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    publisher = registerOutput<String>('publisher');
    settings = registerOutput<String?>('settings');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    typeHandlerVersion = registerOutput<String>('typeHandlerVersion');
    virtualMachineId = registerOutput<String>('virtualMachineId');
  }
}
