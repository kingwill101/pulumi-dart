import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_security_perimeter_link_args.dart';

/// The network security perimeter link resource
///
/// Uses Azure REST API version 2024-06-01-preview. In version 2.x of the Azure Native provider, it used API version 2024-06-01-preview.
///
/// Other available API versions: 2024-07-01, 2024-10-01, 2025-01-01, 2025-03-01, 2025-05-01, 2025-07-01. These can be accessed by generating a local SDK package using the CLI command `pulumi package add azure-native network [ApiVersion]`. See the [version guide](../../../version-guide/#accessing-any-api-version-via-local-packages) for details.
///
/// {{% examples %}}
/// ## Example Usage
/// {{% example %}}
/// ### NspLinksPut
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using AzureNative = Pulumi.AzureNative;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var networkSecurityPerimeterLink = new AzureNative.Network.NetworkSecurityPerimeterLink("networkSecurityPerimeterLink", new()
///     {
///         AutoApprovedRemotePerimeterResourceId = "/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2",
///         LinkName = "link1",
///         LocalInboundProfiles = new[]
///         {
///             "*",
///         },
///         NetworkSecurityPerimeterName = "nsp1",
///         RemoteInboundProfiles = new[]
///         {
///             "*",
///         },
///         ResourceGroupName = "rg1",
///     });
///
/// });
///
///
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	network "github.com/pulumi/pulumi-azure-native-sdk/network/v3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := network.NewNetworkSecurityPerimeterLink(ctx, "networkSecurityPerimeterLink", &network.NetworkSecurityPerimeterLinkArgs{
/// 			AutoApprovedRemotePerimeterResourceId: pulumi.String("/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2"),
/// 			LinkName:                              pulumi.String("link1"),
/// 			LocalInboundProfiles: pulumi.StringArray{
/// 				pulumi.String("*"),
/// 			},
/// 			NetworkSecurityPerimeterName: pulumi.String("nsp1"),
/// 			RemoteInboundProfiles: pulumi.StringArray{
/// 				pulumi.String("*"),
/// 			},
/// 			ResourceGroupName: pulumi.String("rg1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
///
/// ```
///
/// ```hcl
/// terraform {
///   required_providers {
///     azure-native = {
///       source = "pulumi/azure-native"
///     }
///   }
/// }
///
/// resource "azure-native_network_network_security_perimeter_link" "networkSecurityPerimeterLink" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   auto_approved_remote_perimeter_resource_id = "/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2"
///   link_name                                  = "link1"
///   local_inbound_profiles                     = ["*"]
///   network_security_perimeter_name            = "nsp1"
///   remote_inbound_profiles                    = ["*"]
///   resource_group_name                        = "rg1"
/// }
///
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azurenative.network.NetworkSecurityPerimeterLink;
/// import com.pulumi.azurenative.network.NetworkSecurityPerimeterLinkArgs;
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
///         var networkSecurityPerimeterLink = new NetworkSecurityPerimeterLink("networkSecurityPerimeterLink", NetworkSecurityPerimeterLinkArgs.builder()
///             .autoApprovedRemotePerimeterResourceId("/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2")
///             .linkName("link1")
///             .localInboundProfiles("*")
///             .networkSecurityPerimeterName("nsp1")
///             .remoteInboundProfiles("*")
///             .resourceGroupName("rg1")
///             .build());
///
///     }
/// }
///
/// ```
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure_native from "@pulumi/azure-native";
///
/// const networkSecurityPerimeterLink = new azure_native.network.NetworkSecurityPerimeterLink("networkSecurityPerimeterLink", {
///     autoApprovedRemotePerimeterResourceId: "/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2",
///     linkName: "link1",
///     localInboundProfiles: ["*"],
///     networkSecurityPerimeterName: "nsp1",
///     remoteInboundProfiles: ["*"],
///     resourceGroupName: "rg1",
/// });
///
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_azure_native as azure_native
///
/// network_security_perimeter_link = azure_native.network.NetworkSecurityPerimeterLink("networkSecurityPerimeterLink",
///     auto_approved_remote_perimeter_resource_id="/subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2",
///     link_name="link1",
///     local_inbound_profiles=["*"],
///     network_security_perimeter_name="nsp1",
///     remote_inbound_profiles=["*"],
///     resource_group_name="rg1")
///
/// ```
///
/// ```yaml
/// resources:
///   networkSecurityPerimeterLink:
///     type: azure-native:network:NetworkSecurityPerimeterLink
///     properties:
///       autoApprovedRemotePerimeterResourceId: /subscriptions/subId/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityPerimeters/nsp2
///       linkName: link1
///       localInboundProfiles:
///         - '*'
///       networkSecurityPerimeterName: nsp1
///       remoteInboundProfiles:
///         - '*'
///       resourceGroupName: rg1
///
/// ```
///
/// {{% /example %}}
/// {{% /examples %}}
///
/// ## Import
///
/// An existing resource can be imported using its type token, name, and identifier, e.g.
///
/// ```sh
/// $ pulumi import azure-native:network:NetworkSecurityPerimeterLink link1 /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/networkSecurityPerimeters/{networkSecurityPerimeterName}/links/{linkName}
/// ```
class NetworkSecurityPerimeterLink extends pulumi.CustomResource {
  /// Perimeter ARM Id for the remote NSP with which the link gets created in Auto-approval mode. It should be used when the NSP admin have Microsoft.Network/networkSecurityPerimeters/linkPerimeter/action permission on the remote NSP resource.
  late final pulumi.Output<String?> autoApprovedRemotePerimeterResourceId;

  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;

  /// A message passed to the owner of the remote NSP link resource with this connection request. In case of Auto-approved flow, it is default to 'Auto Approved'. Restricted to 140 chars.
  late final pulumi.Output<String?> description;

  /// A unique read-only string that changes whenever the resource is updated.
  late final pulumi.Output<String> etag;

  /// Local Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles.
  late final pulumi.Output<List<String>?> localInboundProfiles;

  /// Local Outbound profile names from which Outbound is allowed. In current version, it is readonly property and it's value is set to ['*'] to allow outbound from all profiles. In later version, user will be able to modify it.
  late final pulumi.Output<List<String>> localOutboundProfiles;

  /// Resource name.
  late final pulumi.Output<String> name;

  /// The provisioning state of the NSP Link resource.
  late final pulumi.Output<String> provisioningState;

  /// Remote Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles. This property can only be updated in auto-approval mode.
  late final pulumi.Output<List<String>?> remoteInboundProfiles;

  /// Remote Outbound profile names from which Outbound is allowed. In current version, it is readonly property and it's value is set to ['*'] to allow outbound from all profiles. In later version, user will be able to modify it.
  late final pulumi.Output<List<String>> remoteOutboundProfiles;

  /// Remote NSP Guid with which the link gets created.
  late final pulumi.Output<String> remotePerimeterGuid;

  /// Remote NSP location with which the link gets created.
  late final pulumi.Output<String> remotePerimeterLocation;

  /// The NSP link state.
  late final pulumi.Output<String> status;

  /// Resource type.
  late final pulumi.Output<String> type;

  /// Creates a new [NetworkSecurityPerimeterLink].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [NetworkSecurityPerimeterLink]. {@macro pulumi_network_network_security_perimeter_link_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  NetworkSecurityPerimeterLink(
    String name, {
    NetworkSecurityPerimeterLinkArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:network:NetworkSecurityPerimeterLink',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    autoApprovedRemotePerimeterResourceId = registerOutput<String?>(
      'autoApprovedRemotePerimeterResourceId',
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    description = registerOutput<String?>('description');
    etag = registerOutput<String>('etag');
    localInboundProfiles = registerOutput<List<String>?>(
      'localInboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    localOutboundProfiles = registerOutput<List<String>>(
      'localOutboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    provisioningState = registerOutput<String>('provisioningState');
    remoteInboundProfiles = registerOutput<List<String>?>(
      'remoteInboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    remoteOutboundProfiles = registerOutput<List<String>>(
      'remoteOutboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    remotePerimeterGuid = registerOutput<String>('remotePerimeterGuid');
    remotePerimeterLocation = registerOutput<String>('remotePerimeterLocation');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [NetworkSecurityPerimeterLink] resource.
  NetworkSecurityPerimeterLink.reference(String urn)
    : super(
        'azure-native:network:NetworkSecurityPerimeterLink',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    autoApprovedRemotePerimeterResourceId = registerOutput<String?>(
      'autoApprovedRemotePerimeterResourceId',
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    description = registerOutput<String?>('description');
    etag = registerOutput<String>('etag');
    localInboundProfiles = registerOutput<List<String>?>(
      'localInboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    localOutboundProfiles = registerOutput<List<String>>(
      'localOutboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    provisioningState = registerOutput<String>('provisioningState');
    remoteInboundProfiles = registerOutput<List<String>?>(
      'remoteInboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    remoteOutboundProfiles = registerOutput<List<String>>(
      'remoteOutboundProfiles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    remotePerimeterGuid = registerOutput<String>('remotePerimeterGuid');
    remotePerimeterLocation = registerOutput<String>('remotePerimeterLocation');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
  }
}
