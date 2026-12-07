import 'package:pulumi/pulumi.dart' as pulumi;
import 'inference_token_args.dart';
import 'inference_token_cost_cap.dart';
import 'inference_token_state.dart';

/// Provides a Hetzner Inference Token resource.
///
/// This can be used to create, modify, and delete Inference Tokens.
///
/// If the Inference Token resource was imported, the key value will be null because it is only returned by the API during creation.
///
/// The Inference Token per-model usage details are not supported in this provider.
///
/// See the [Inference Tokens API documentation](https://docs.hetzner.cloud/reference/hetzner#tag/inference-tokens) for more details.
///
/// **Experimental:** Support for the Inference API is experimental, breaking changes may occur within minor releases.
/// See https://github.com/hetznercloud/terraform-provider-hcloud/issues/1574 for more details.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as hcloud from "@pulumi/hcloud";
///
/// const usageBased = hcloud.getInferenceTokenType({
///     name: "usgb",
/// });
/// const example = new hcloud.InferenceToken("example", {
///     name: "example1",
///     inferenceTokenType: name,
///     labels: {
///         key: "value",
///     },
///     costCap: {
///         amount: "20.00",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_hcloud as hcloud
///
/// usage_based = hcloud.get_inference_token_type(name="usgb")
/// example = hcloud.InferenceToken("example",
///     name="example1",
///     inference_token_type=name,
///     labels={
///         "key": "value",
///     },
///     cost_cap={
///         "amount": "20.00",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using HCloud = Pulumi.HCloud;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var usageBased = HCloud.GetInferenceTokenType.Invoke(new()
///     {
///         Name = "usgb",
///     });
///
///     var example = new HCloud.InferenceToken("example", new()
///     {
///         Name = "example1",
///         InferenceTokenType = name,
///         Labels =
///         {
///             { "key", "value" },
///         },
///         CostCap = new HCloud.Inputs.InferenceTokenCostCapArgs
///         {
///             Amount = "20.00",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-hcloud/sdk/go/hcloud"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := hcloud.GetInferenceTokenType(ctx, &hcloud.GetInferenceTokenTypeArgs{
/// 			Name: pulumi.StringRef("usgb"),
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = hcloud.NewInferenceToken(ctx, "example", &hcloud.InferenceTokenArgs{
/// 			Name:               pulumi.String("example1"),
/// 			InferenceTokenType: pulumi.Any(name),
/// 			Labels: pulumi.StringMap{
/// 				"key": pulumi.String("value"),
/// 			},
/// 			CostCap: &hcloud.InferenceTokenCostCapArgs{
/// 				Amount: "20.00",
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
///     hcloud = {
///       source = "pulumi/hcloud"
///     }
///   }
/// }
///
/// data "hcloud_inference_token_type" "usageBased" {
///   name = "usgb"
/// }
///
/// resource "hcloud_inference_token" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                 = "example1"
///   inference_token_type = name
///   labels = {
///     "key" = "value"
///   }
///   cost_cap = {
///     amount = "20.00"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.hcloud.HcloudFunctions;
/// import com.pulumi.hcloud.inputs.GetInferenceTokenTypeArgs;
/// import com.pulumi.hcloud.InferenceToken;
/// import com.pulumi.hcloud.InferenceTokenArgs;
/// import com.pulumi.hcloud.inputs.InferenceTokenCostCapArgs;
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
///         final var usageBased = HcloudFunctions.getInferenceTokenType(GetInferenceTokenTypeArgs.builder()
///             .name("usgb")
///             .build());
///
///         var example = new InferenceToken("example", InferenceTokenArgs.builder()
///             .name("example1")
///             .inferenceTokenType(name)
///             .labels(Map.of("key", "value"))
///             .costCap(InferenceTokenCostCapArgs.builder()
///                 .amount("20.00")
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: hcloud:InferenceToken
///     properties:
///       name: example1
///       inferenceTokenType: ${name}
///       labels:
///         key: value
///       costCap:
///         amount: '20.00'
/// variables:
///   usageBased:
///     fn::invoke:
///       function: hcloud:getInferenceTokenType
///       arguments:
///         name: usgb
/// ```
///
///
/// ## Import
///
/// The `pulumi import` command can be used, for example:
///
/// ```sh
/// $ pulumi import hcloud:index/inferenceToken:InferenceToken example "$INFERENCE_TOKEN_ID"
/// $ pulumi import hcloud:index/inferenceToken:InferenceToken example "$INFERENCE_TOKEN_NAME"
/// ```
class InferenceToken extends pulumi.CustomResource {
  /// Monthly cost cap of the Inference Token.
  late final pulumi.Output<InferenceTokenCostCap> costCap;
  /// Name of the Inference Token Type.
  late final pulumi.Output<String> inferenceTokenType;
  /// Key of the Inference Token.
  late final pulumi.Output<String> key;
  /// Prefix of the Inference Token key.
  late final pulumi.Output<String> keyPrefix;
  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  late final pulumi.Output<Map<String, String>> labels;
  /// Name of the Inference Token.
  late final pulumi.Output<String> name;

  /// Creates a new [InferenceToken].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InferenceToken]. {@macro pulumi_index_inference_token_inference_token_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InferenceToken(
    String name, {
    InferenceTokenArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'hcloud:index/inferenceToken:InferenceToken',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '1.44.0').merge(options),
          additionalSecretOutputs: const ['key'],
        ) {
    costCap = registerOutput<InferenceTokenCostCap>('costCap', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    inferenceTokenType = registerOutput<String>('inferenceTokenType');
    key = registerOutput<String>('key', isSecret: true);
    keyPrefix = registerOutput<String>('keyPrefix');
    labels = registerOutput<Map<String, String>>('labels', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    this.name = registerOutput<String>('name');
  }

  /// Gets an existing [InferenceToken] resource's state with the given [name] and [id].
  static InferenceToken get(
    String name,
    pulumi.Input<String> id, {
    InferenceTokenState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return InferenceToken._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  InferenceToken._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'hcloud:index/inferenceToken:InferenceToken',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    costCap = registerOutput<InferenceTokenCostCap>('costCap', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    inferenceTokenType = registerOutput<String>('inferenceTokenType');
    key = registerOutput<String>('key', isSecret: true);
    keyPrefix = registerOutput<String>('keyPrefix');
    labels = registerOutput<Map<String, String>>('labels', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    this.name = registerOutput<String>('name');
  }

  /// Creates a typed reference to an existing [InferenceToken] resource.
  InferenceToken.reference(String urn)
    : super(
        'hcloud:index/inferenceToken:InferenceToken',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
          additionalSecretOutputs: const ['key'],
        isResourceReference: true,
      ) {
    costCap = registerOutput<InferenceTokenCostCap>('costCap', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InferenceTokenCostCap.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    inferenceTokenType = registerOutput<String>('inferenceTokenType');
    key = registerOutput<String>('key', isSecret: true);
    keyPrefix = registerOutput<String>('keyPrefix');
    labels = registerOutput<Map<String, String>>('labels', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    this.name = registerOutput<String>('name');
  }
}
