import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_rulestack_args.dart';
import 'get_local_rulestack_result.dart';

/// Use this data source to access information about an existing Palo Alto Networks Rulestack.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure from "@pulumi/azure";
///
/// const example = azure.paloalto.getLocalRulestack({
///     name: "existing",
///     resourceGroupName: "existing",
/// });
/// export const id = example.then(example => example.id);
/// ```
/// ```python
/// import pulumi
/// import pulumi_azure as azure
///
/// example = azure.paloalto.get_local_rulestack(name="existing",
///     resource_group_name="existing")
/// pulumi.export("id", example.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Azure = Pulumi.Azure;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Azure.PaloAlto.GetLocalRulestack.Invoke(new()
///     {
///         Name = "existing",
///         ResourceGroupName = "existing",
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["id"] = example.Apply(getLocalRulestackResult => getLocalRulestackResult.Id),
///     };
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-azure/sdk/v6/go/azure/paloalto"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := paloalto.LookupLocalRulestack(ctx, &paloalto.LookupLocalRulestackArgs{
/// 			Name:              "existing",
/// 			ResourceGroupName: "existing",
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		ctx.Export("id", example.Id)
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
/// data "azure_paloalto_local_rulestack" "example" {
///   name                = "existing"
///   resource_group_name = "existing"
/// }
///
/// output "id" {
///   value = data.azure_paloalto_local_rulestack.example.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azure.paloalto.PaloaltoFunctions;
/// import com.pulumi.azure.paloalto.inputs.GetLocalRulestackArgs;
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
///         final var example = PaloaltoFunctions.getLocalRulestack(GetLocalRulestackArgs.builder()
///             .name("existing")
///             .resourceGroupName("existing")
///             .build());
///
///         ctx.export("id", example.id());
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   example:
///     fn::invoke:
///       function: azure:paloalto:getLocalRulestack
///       arguments:
///         name: existing
///         resourceGroupName: existing
/// outputs:
///   id: ${example.id}
/// ```
///
///
/// ## API Providers
///
/// &lt;!-- This section is generated, changes will be overwritten --&gt;
/// This data source uses the following Azure API Providers:
///
/// * `PaloAltoNetworks.Cloudngfw` - 2025-10-08
/// [args] Arguments passed to this invoke. {@macro pulumi_paloalto_get_local_rulestack_get_local_rulestack_args_doc}
/// [options] Invoke options controlling this call.
Future<GetLocalRulestackResult> getLocalRulestack(
  GetLocalRulestackArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'azure:paloalto/getLocalRulestack:getLocalRulestack',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetLocalRulestackResult.fromMap(result);
}

pulumi.Output<GetLocalRulestackResult> getLocalRulestackOutput(
  GetLocalRulestackArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'azure:paloalto/getLocalRulestack:getLocalRulestack',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetLocalRulestackResult.fromMap);
}
