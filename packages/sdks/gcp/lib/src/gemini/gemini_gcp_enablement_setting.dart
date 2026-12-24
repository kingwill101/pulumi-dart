import 'package:pulumi/pulumi.dart' as pulumi;

import 'gemini_gcp_enablement_setting_args.dart';
import 'gemini_gcp_enablement_setting_state.dart';

/// The resource for managing GeminiGcpEnablement settings for Admin Control.
///
///
///
///
/// ## Example Usage
///
/// ### Gemini Gemini Gcp Enablement Setting Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const example = new gcp.gemini.GeminiGcpEnablementSetting("example", {
///     geminiGcpEnablementSettingId: "ls1-tf",
///     location: "global",
///     labels: {
///         my_key: "my_value",
///     },
///     enableCustomerDataSharing: true,
///     webGroundingType: "WEB_GROUNDING_FOR_ENTERPRISE",
///     mutationsEnabled: true,
///     releaseChannel: "EXPERIMENTAL",
///     hasCustomInstructions: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// example = gcp.gemini.GeminiGcpEnablementSetting("example",
///     gemini_gcp_enablement_setting_id="ls1-tf",
///     location="global",
///     labels={
///         "my_key": "my_value",
///     },
///     enable_customer_data_sharing=True,
///     web_grounding_type="WEB_GROUNDING_FOR_ENTERPRISE",
///     mutations_enabled=True,
///     release_channel="EXPERIMENTAL",
///     has_custom_instructions=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Gcp.Gemini.GeminiGcpEnablementSetting("example", new()
///     {
///         GeminiGcpEnablementSettingId = "ls1-tf",
///         Location = "global",
///         Labels =
///         {
///             { "my_key", "my_value" },
///         },
///         EnableCustomerDataSharing = true,
///         WebGroundingType = "WEB_GROUNDING_FOR_ENTERPRISE",
///         MutationsEnabled = true,
///         ReleaseChannel = "EXPERIMENTAL",
///         HasCustomInstructions = true,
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
/// 		_, err := gemini.NewGeminiGcpEnablementSetting(ctx, "example", &gemini.GeminiGcpEnablementSettingArgs{
/// 			GeminiGcpEnablementSettingId: pulumi.String("ls1-tf"),
/// 			Location:                     pulumi.String("global"),
/// 			Labels: pulumi.StringMap{
/// 				"my_key": pulumi.String("my_value"),
/// 			},
/// 			EnableCustomerDataSharing: pulumi.Bool(true),
/// 			WebGroundingType:          pulumi.String("WEB_GROUNDING_FOR_ENTERPRISE"),
/// 			MutationsEnabled:          pulumi.Bool(true),
/// 			ReleaseChannel:            pulumi.String("EXPERIMENTAL"),
/// 			HasCustomInstructions:     pulumi.Bool(true),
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
/// resource "gcp_gemini_gemini_gcp_enablement_setting" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   gemini_gcp_enablement_setting_id = "ls1-tf"
///   location                         = "global"
///   labels = {
///     "my_key" = "my_value"
///   }
///   enable_customer_data_sharing = true
///   web_grounding_type           = "WEB_GROUNDING_FOR_ENTERPRISE"
///   mutations_enabled            = true
///   release_channel              = "EXPERIMENTAL"
///   has_custom_instructions      = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.gemini.GeminiGcpEnablementSetting;
/// import com.pulumi.gcp.gemini.GeminiGcpEnablementSettingArgs;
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
///         var example = new GeminiGcpEnablementSetting("example", GeminiGcpEnablementSettingArgs.builder()
///             .geminiGcpEnablementSettingId("ls1-tf")
///             .location("global")
///             .labels(Map.of("my_key", "my_value"))
///             .enableCustomerDataSharing(true)
///             .webGroundingType("WEB_GROUNDING_FOR_ENTERPRISE")
///             .mutationsEnabled(true)
///             .releaseChannel("EXPERIMENTAL")
///             .hasCustomInstructions(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: gcp:gemini:GeminiGcpEnablementSetting
///     properties:
///       geminiGcpEnablementSettingId: ls1-tf
///       location: global
///       labels:
///         my_key: my_value
///       enableCustomerDataSharing: true
///       webGroundingType: WEB_GROUNDING_FOR_ENTERPRISE
///       mutationsEnabled: true
///       releaseChannel: EXPERIMENTAL
///       hasCustomInstructions: true
/// ```
///
///
/// ## Import
///
/// GeminiGcpEnablementSetting can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/geminiGcpEnablementSettings/{{gemini_gcp_enablement_setting_id}}`
/// * `{{project}}/{{location}}/{{gemini_gcp_enablement_setting_id}}`
/// * `{{location}}/{{gemini_gcp_enablement_setting_id}}`
///
///
/// When using the `pulumi import` command, GeminiGcpEnablementSetting can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting default projects/{{project}}/locations/{{location}}/geminiGcpEnablementSettings/{{gemini_gcp_enablement_setting_id}}
/// $ pulumi import gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting default {{project}}/{{location}}/{{gemini_gcp_enablement_setting_id}}
/// $ pulumi import gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting default {{location}}/{{gemini_gcp_enablement_setting_id}}
/// ```
class GeminiGcpEnablementSetting extends pulumi.CustomResource {
  /// Create time stamp.
  late final pulumi.Output<String> createTime;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// (Optional, Deprecated)
  /// Whether web grounding should be disabled.
  ///
  /// &gt; **Warning:** `disableWebGrounding` is deprecated. Use `webGroundingType` instead.
  late final pulumi.Output<bool?> disableWebGrounding;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// Whether customer data sharing should be enabled.
  late final pulumi.Output<bool?> enableCustomerDataSharing;

  /// The Cloud Storage bucket name allocated for this setting.
  /// Note: Please make sure the cloudaicompanion service agent
  /// `service-&lt;PROJECT-NUMBER&gt;@gcp-sa-cloudaicompanion.iam.gserviceaccount.com`
  /// has `storage.objects.get` and `storage.objects.create` permission to the
  /// Cloud Storage bucket.
  late final pulumi.Output<String?> gcsBucket;

  /// The Gemini enterprise project for this setting.
  /// Format: projects/{project}
  /// The `{project}` segment can be the project ID or project number.
  late final pulumi.Output<String?> geminiEnterpriseProject;

  /// Id of the Gemini Gcp Enablement setting.
  late final pulumi.Output<String> geminiGcpEnablementSettingId;

  /// Indicates whether custom instructions are defined.
  late final pulumi.Output<bool?> hasCustomInstructions;

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  late final pulumi.Output<String> location;

  /// Whether resource mutations should be enabled.
  late final pulumi.Output<bool?> mutationsEnabled;

  /// Identifier. Name of the resource.
  /// Format:projects/{project}/locations/{location}/geminiGcpEnablementSettings/{geminiGcpEnablementSetting}
  late final pulumi.Output<String> name;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Specifies the release channel for Gemini features. The release channel determines which set of features are available to the user.
  /// Possible values are: `STABLE`, `EXPERIMENTAL`.
  late final pulumi.Output<String?> releaseChannel;

  /// Update time stamp.
  late final pulumi.Output<String> updateTime;

  /// Web grounding type.
  /// Possible values:
  /// GROUNDING_WITH_GOOGLE_SEARCH
  /// WEB_GROUNDING_FOR_ENTERPRISE
  late final pulumi.Output<String?> webGroundingType;

  /// Creates a new [GeminiGcpEnablementSetting].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [GeminiGcpEnablementSetting]. {@macro pulumi_gemini_gemini_gcp_enablement_setting_gemini_gcp_enablement_setting_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  GeminiGcpEnablementSetting(
    String name, {
    GeminiGcpEnablementSettingArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
         additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
       ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    disableWebGrounding = registerOutput<bool?>('disableWebGrounding');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    enableCustomerDataSharing = registerOutput<bool?>(
      'enableCustomerDataSharing',
    );
    gcsBucket = registerOutput<String?>('gcsBucket');
    geminiEnterpriseProject = registerOutput<String?>(
      'geminiEnterpriseProject',
    );
    geminiGcpEnablementSettingId = registerOutput<String>(
      'geminiGcpEnablementSettingId',
    );
    hasCustomInstructions = registerOutput<bool?>('hasCustomInstructions');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    mutationsEnabled = registerOutput<bool?>('mutationsEnabled');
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
    updateTime = registerOutput<String>('updateTime');
    webGroundingType = registerOutput<String?>('webGroundingType');
  }

  /// Gets an existing [GeminiGcpEnablementSetting] resource's state with the given [name] and [id].
  static GeminiGcpEnablementSetting get(
    String name,
    pulumi.Input<String> id, {
    GeminiGcpEnablementSettingState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return GeminiGcpEnablementSetting._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  GeminiGcpEnablementSetting._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    disableWebGrounding = registerOutput<bool?>('disableWebGrounding');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    enableCustomerDataSharing = registerOutput<bool?>(
      'enableCustomerDataSharing',
    );
    gcsBucket = registerOutput<String?>('gcsBucket');
    geminiEnterpriseProject = registerOutput<String?>(
      'geminiEnterpriseProject',
    );
    geminiGcpEnablementSettingId = registerOutput<String>(
      'geminiGcpEnablementSettingId',
    );
    hasCustomInstructions = registerOutput<bool?>('hasCustomInstructions');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    mutationsEnabled = registerOutput<bool?>('mutationsEnabled');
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
    updateTime = registerOutput<String>('updateTime');
    webGroundingType = registerOutput<String?>('webGroundingType');
  }

  /// Creates a typed reference to an existing [GeminiGcpEnablementSetting] resource.
  GeminiGcpEnablementSetting.reference(String urn)
    : super(
        'gcp:gemini/geminiGcpEnablementSetting:GeminiGcpEnablementSetting',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    disableWebGrounding = registerOutput<bool?>('disableWebGrounding');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    enableCustomerDataSharing = registerOutput<bool?>(
      'enableCustomerDataSharing',
    );
    gcsBucket = registerOutput<String?>('gcsBucket');
    geminiEnterpriseProject = registerOutput<String?>(
      'geminiEnterpriseProject',
    );
    geminiGcpEnablementSettingId = registerOutput<String>(
      'geminiGcpEnablementSettingId',
    );
    hasCustomInstructions = registerOutput<bool?>('hasCustomInstructions');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    mutationsEnabled = registerOutput<bool?>('mutationsEnabled');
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
    updateTime = registerOutput<String>('updateTime');
    webGroundingType = registerOutput<String?>('webGroundingType');
  }
}
