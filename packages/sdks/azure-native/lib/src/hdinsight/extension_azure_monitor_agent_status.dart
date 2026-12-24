import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_selected_configurations_response.dart';
import 'extension_azure_monitor_agent_status_args.dart';

/// The azure monitor status response.
///
/// Uses Azure REST API version 2024-08-01-preview. In version 2.x of the Azure Native provider, it used API version 2024-08-01-preview.
///
/// Other available API versions: 2025-01-15-preview. These can be accessed by generating a local SDK package using the CLI command `pulumi package add azure-native hdinsight [ApiVersion]`. See the [version guide](../../../version-guide/#accessing-any-api-version-via-local-packages) for details.
///
/// {{% examples %}}
/// ## Example Usage
/// {{% example %}}
/// ### Enable azure monitoring agent
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using AzureNative = Pulumi.AzureNative;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var extensionAzureMonitorAgentStatus = new AzureNative.HDInsight.ExtensionAzureMonitorAgentStatus("extensionAzureMonitorAgentStatus", new()
///     {
///         ClusterName = "cluster1",
///         PrimaryKey = "**********",
///         ResourceGroupName = "rg1",
///         WorkspaceId = "a2090ead-8c9f-4fba-b70e-533e3e003163",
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
/// 	hdinsight "github.com/pulumi/pulumi-azure-native-sdk/hdinsight/v3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := hdinsight.NewExtensionAzureMonitorAgentStatus(ctx, "extensionAzureMonitorAgentStatus", &hdinsight.ExtensionAzureMonitorAgentStatusArgs{
/// 			ClusterName:       pulumi.String("cluster1"),
/// 			PrimaryKey:        pulumi.String("**********"),
/// 			ResourceGroupName: pulumi.String("rg1"),
/// 			WorkspaceId:       pulumi.String("a2090ead-8c9f-4fba-b70e-533e3e003163"),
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
/// resource "azure-native_hdinsight_extension_azure_monitor_agent_status" "extensionAzureMonitorAgentStatus" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cluster_name        = "cluster1"
///   primary_key         = "**********"
///   resource_group_name = "rg1"
///   workspace_id        = "a2090ead-8c9f-4fba-b70e-533e3e003163"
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
/// import com.pulumi.azurenative.hdinsight.ExtensionAzureMonitorAgentStatus;
/// import com.pulumi.azurenative.hdinsight.ExtensionAzureMonitorAgentStatusArgs;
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
///         var extensionAzureMonitorAgentStatus = new ExtensionAzureMonitorAgentStatus("extensionAzureMonitorAgentStatus", ExtensionAzureMonitorAgentStatusArgs.builder()
///             .clusterName("cluster1")
///             .primaryKey("**********")
///             .resourceGroupName("rg1")
///             .workspaceId("a2090ead-8c9f-4fba-b70e-533e3e003163")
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
/// const extensionAzureMonitorAgentStatus = new azure_native.hdinsight.ExtensionAzureMonitorAgentStatus("extensionAzureMonitorAgentStatus", {
///     clusterName: "cluster1",
///     primaryKey: "**********",
///     resourceGroupName: "rg1",
///     workspaceId: "a2090ead-8c9f-4fba-b70e-533e3e003163",
/// });
///
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_azure_native as azure_native
///
/// extension_azure_monitor_agent_status = azure_native.hdinsight.ExtensionAzureMonitorAgentStatus("extensionAzureMonitorAgentStatus",
///     cluster_name="cluster1",
///     primary_key="**********",
///     resource_group_name="rg1",
///     workspace_id="a2090ead-8c9f-4fba-b70e-533e3e003163")
///
/// ```
///
/// ```yaml
/// resources:
///   extensionAzureMonitorAgentStatus:
///     type: azure-native:hdinsight:ExtensionAzureMonitorAgentStatus
///     properties:
///       clusterName: cluster1
///       primaryKey: '**********'
///       resourceGroupName: rg1
///       workspaceId: a2090ead-8c9f-4fba-b70e-533e3e003163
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
/// $ pulumi import azure-native:hdinsight:ExtensionAzureMonitorAgentStatus myresource1 /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.HDInsight/clusters/{clusterName}/extensions/azureMonitorAgent
/// ```
class ExtensionAzureMonitorAgentStatus extends pulumi.CustomResource {
  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;

  /// The status of the monitor on the HDInsight cluster.
  late final pulumi.Output<bool?> clusterMonitoringEnabled;

  /// The selected configurations.
  late final pulumi.Output<AzureMonitorSelectedConfigurationsResponse?>
  selectedConfigurations;

  /// The workspace ID of the monitor on the HDInsight cluster.
  late final pulumi.Output<String?> workspaceId;

  /// Creates a new [ExtensionAzureMonitorAgentStatus].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ExtensionAzureMonitorAgentStatus]. {@macro pulumi_hdinsight_extension_azure_monitor_agent_status_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ExtensionAzureMonitorAgentStatus(
    String name, {
    ExtensionAzureMonitorAgentStatusArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:hdinsight:ExtensionAzureMonitorAgentStatus',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    azureApiVersion = registerOutput<String>('azureApiVersion');
    clusterMonitoringEnabled = registerOutput<bool?>(
      'clusterMonitoringEnabled',
    );
    selectedConfigurations =
        registerOutput<AzureMonitorSelectedConfigurationsResponse?>(
          'selectedConfigurations',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            AzureMonitorSelectedConfigurationsResponse.fromMap,
          ),
        );
    workspaceId = registerOutput<String?>('workspaceId');
  }

  /// Creates a typed reference to an existing [ExtensionAzureMonitorAgentStatus] resource.
  ExtensionAzureMonitorAgentStatus.reference(String urn)
    : super(
        'azure-native:hdinsight:ExtensionAzureMonitorAgentStatus',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    azureApiVersion = registerOutput<String>('azureApiVersion');
    clusterMonitoringEnabled = registerOutput<bool?>(
      'clusterMonitoringEnabled',
    );
    selectedConfigurations =
        registerOutput<AzureMonitorSelectedConfigurationsResponse?>(
          'selectedConfigurations',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            AzureMonitorSelectedConfigurationsResponse.fromMap,
          ),
        );
    workspaceId = registerOutput<String?>('workspaceId');
  }
}
