import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_channel_setting_args.dart';
import 'release_channel_setting_state.dart';

/// The resource for managing ReleaseChannel settings for Admin Control.
///
///
///
///
/// ## Example Usage
///
/// ### Gemini Release Channel Setting Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const example = new gcp.gemini.ReleaseChannelSetting("example", {
///     releaseChannelSettingId: "ls1-tf",
///     location: "global",
///     labels: {
///         my_key: "my_value",
///     },
///     releaseChannel: "EXPERIMENTAL",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// example = gcp.gemini.ReleaseChannelSetting("example",
///     release_channel_setting_id="ls1-tf",
///     location="global",
///     labels={
///         "my_key": "my_value",
///     },
///     release_channel="EXPERIMENTAL")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Gcp.Gemini.ReleaseChannelSetting("example", new()
///     {
///         ReleaseChannelSettingId = "ls1-tf",
///         Location = "global",
///         Labels =
///         {
///             { "my_key", "my_value" },
///         },
///         ReleaseChannel = "EXPERIMENTAL",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/gemini"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := gemini.NewReleaseChannelSetting(ctx, "example", &gemini.ReleaseChannelSettingArgs{
/// 			ReleaseChannelSettingId: pulumi.String("ls1-tf"),
/// 			Location:                pulumi.String("global"),
/// 			Labels: pulumi.StringMap{
/// 				"my_key": pulumi.String("my_value"),
/// 			},
/// 			ReleaseChannel: pulumi.String("EXPERIMENTAL"),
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
///     gcp = {
///       source = "pulumi/gcp"
///     }
///   }
/// }
///
/// resource "gcp_gemini_release_channel_setting" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   release_channel_setting_id = "ls1-tf"
///   location                   = "global"
///   labels = {
///     "my_key" = "my_value"
///   }
///   release_channel = "EXPERIMENTAL"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.gemini.ReleaseChannelSetting;
/// import com.pulumi.gcp.gemini.ReleaseChannelSettingArgs;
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
///         var example = new ReleaseChannelSetting("example", ReleaseChannelSettingArgs.builder()
///             .releaseChannelSettingId("ls1-tf")
///             .location("global")
///             .labels(Map.of("my_key", "my_value"))
///             .releaseChannel("EXPERIMENTAL")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: gcp:gemini:ReleaseChannelSetting
///     properties:
///       releaseChannelSettingId: ls1-tf
///       location: global
///       labels:
///         my_key: my_value
///       releaseChannel: EXPERIMENTAL
/// ```
///
///
/// ## Import
///
/// ReleaseChannelSetting can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/releaseChannelSettings/{{release_channel_setting_id}}`
/// * `{{project}}/{{location}}/{{release_channel_setting_id}}`
/// * `{{location}}/{{release_channel_setting_id}}`
///
///
/// When using the `pulumi import` command, ReleaseChannelSetting can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:gemini/releaseChannelSetting:ReleaseChannelSetting default projects/{{project}}/locations/{{location}}/releaseChannelSettings/{{release_channel_setting_id}}
/// $ pulumi import gcp:gemini/releaseChannelSetting:ReleaseChannelSetting default {{project}}/{{location}}/{{release_channel_setting_id}}
/// $ pulumi import gcp:gemini/releaseChannelSetting:ReleaseChannelSetting default {{location}}/{{release_channel_setting_id}}
/// ```
class ReleaseChannelSetting extends pulumi.CustomResource {
  /// Create time stamp.
  late final pulumi.Output<String> createTime;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  late final pulumi.Output<String> location;

  /// Identifier. Name of the resource.
  /// Format:projects/{project}/locations/{location}/releaseChannelSettings/{releaseChannelSetting}
  late final pulumi.Output<String> name;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Release channel to be used.
  /// Possible values:
  /// STABLE
  /// EXPERIMENTAL
  late final pulumi.Output<String?> releaseChannel;

  /// Id of the Release Channel Setting.
  late final pulumi.Output<String> releaseChannelSettingId;

  /// Update time stamp.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ReleaseChannelSetting].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ReleaseChannelSetting]. {@macro pulumi_gemini_release_channel_setting_release_channel_setting_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ReleaseChannelSetting(
    String name, {
    ReleaseChannelSettingArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gemini/releaseChannelSetting:ReleaseChannelSetting',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
         additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
       ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    releaseChannel = registerOutput<String?>('releaseChannel');
    releaseChannelSettingId = registerOutput<String>('releaseChannelSettingId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Gets an existing [ReleaseChannelSetting] resource's state with the given [name] and [id].
  static ReleaseChannelSetting get(
    String name,
    pulumi.Input<String> id, {
    ReleaseChannelSettingState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ReleaseChannelSetting._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ReleaseChannelSetting._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gemini/releaseChannelSetting:ReleaseChannelSetting',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    releaseChannel = registerOutput<String?>('releaseChannel');
    releaseChannelSettingId = registerOutput<String>('releaseChannelSettingId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ReleaseChannelSetting] resource.
  ReleaseChannelSetting.reference(String urn)
    : super(
        'gcp:gemini/releaseChannelSetting:ReleaseChannelSetting',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    releaseChannel = registerOutput<String?>('releaseChannel');
    releaseChannelSettingId = registerOutput<String>('releaseChannelSettingId');
    updateTime = registerOutput<String>('updateTime');
  }
}
