import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_channel_args.dart';
import 'backup_channel_state.dart';

/// A BackupChannel imposes constraints on where clusters can be backed up.
/// The BackupChannel should be in the same project and region
/// as the cluster being backed up.
/// The backup can be created only in destination_project.
///
///
/// To get more information about BackupChannel, see:
///
/// * [API documentation](https://cloud.google.com/kubernetes-engine/docs/add-on/backup-for-gke/reference/rest/v1/projects.locations.backupChannels)
/// * How-to Guides
/// * [Official Documentation](https://cloud.google.com/kubernetes-engine/docs/add-on/backup-for-gke)
///
///
/// ## Example Usage
///
/// ### Gkebackup Backupchannel Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const basic = new gcp.gkebackup.BackupChannel("basic", {
///     name: "basic-channel",
///     location: "us-east1",
///     description: "Description",
///     destinationProject: "projects/24240755850",
///     labels: {
///         key: "some-value",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// basic = gcp.gkebackup.BackupChannel("basic",
///     name="basic-channel",
///     location="us-east1",
///     description="Description",
///     destination_project="projects/24240755850",
///     labels={
///         "key": "some-value",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var basic = new Gcp.GkeBackup.BackupChannel("basic", new()
///     {
///         Name = "basic-channel",
///         Location = "us-east1",
///         Description = "Description",
///         DestinationProject = "projects/24240755850",
///         Labels =
///         {
///             { "key", "some-value" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/gkebackup"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := gkebackup.NewBackupChannel(ctx, "basic", &gkebackup.BackupChannelArgs{
/// 			Name:               pulumi.String("basic-channel"),
/// 			Location:           pulumi.String("us-east1"),
/// 			Description:        pulumi.String("Description"),
/// 			DestinationProject: pulumi.String("projects/24240755850"),
/// 			Labels: pulumi.StringMap{
/// 				"key": pulumi.String("some-value"),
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
///     gcp = {
///       source = "pulumi/gcp"
///     }
///   }
/// }
///
/// resource "gcp_gkebackup_backup_channel" "basic" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                = "basic-channel"
///   location            = "us-east1"
///   description         = "Description"
///   destination_project = "projects/24240755850"
///   labels = {
///     "key" = "some-value"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.gkebackup.BackupChannel;
/// import com.pulumi.gcp.gkebackup.BackupChannelArgs;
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
///         var basic = new BackupChannel("basic", BackupChannelArgs.builder()
///             .name("basic-channel")
///             .location("us-east1")
///             .description("Description")
///             .destinationProject("projects/24240755850")
///             .labels(Map.of("key", "some-value"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   basic:
///     type: gcp:gkebackup:BackupChannel
///     properties:
///       name: basic-channel
///       location: us-east1
///       description: Description
///       destinationProject: projects/24240755850
///       labels:
///         key: some-value
/// ```
///
///
/// ## Import
///
/// BackupChannel can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/backupChannels/{{name}}`
/// * `{{project}}/{{location}}/{{name}}`
/// * `{{location}}/{{name}}`
///
///
/// When using the `pulumi import` command, BackupChannel can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:gkebackup/backupChannel:BackupChannel default projects/{{project}}/locations/{{location}}/backupChannels/{{name}}
/// $ pulumi import gcp:gkebackup/backupChannel:BackupChannel default {{project}}/{{location}}/{{name}}
/// $ pulumi import gcp:gkebackup/backupChannel:BackupChannel default {{location}}/{{name}}
/// ```
class BackupChannel extends pulumi.CustomResource {
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// User specified descriptive string for this BackupChannel.
  late final pulumi.Output<String?> description;

  /// The project where Backups are allowed to be stored.
  /// The format is `projects/{project}`.
  /// {project} can be project number or project id.
  late final pulumi.Output<String> destinationProject;

  /// The projectId where Backups are allowed to be stored.
  /// Example Project ID: "my-project-id".
  late final pulumi.Output<String> destinationProjectId;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// etag is used for optimistic concurrency control as a way to help prevent simultaneous
  /// updates of a backup channel from overwriting each other. It is strongly suggested that
  /// systems make use of the 'etag' in the read-modify-write cycle to perform BackupChannel updates
  /// in order to avoid race conditions: An etag is returned in the response to backupChannels.get,
  /// and systems are expected to put that etag in the request to backupChannels.patch or
  /// backupChannels.delete to ensure that their change will be applied to the same version of the resource.
  late final pulumi.Output<String> etag;

  /// Description: A set of custom labels supplied by the user.
  /// A list of key-&gt;value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// The region of the Backup Channel.
  late final pulumi.Output<String> location;

  /// The full name of the BackupChannel Resource.
  late final pulumi.Output<String> name;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Server generated, unique identifier of UUID format.
  late final pulumi.Output<String> uid;

  /// Creates a new [BackupChannel].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [BackupChannel]. {@macro pulumi_gkebackup_backup_channel_backup_channel_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  BackupChannel(
    String name, {
    BackupChannelArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gkebackup/backupChannel:BackupChannel',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
         additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
       ) {
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    destinationProject = registerOutput<String>('destinationProject');
    destinationProjectId = registerOutput<String>('destinationProjectId');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    etag = registerOutput<String>('etag');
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
    uid = registerOutput<String>('uid');
  }

  /// Gets an existing [BackupChannel] resource's state with the given [name] and [id].
  static BackupChannel get(
    String name,
    pulumi.Input<String> id, {
    BackupChannelState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return BackupChannel._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  BackupChannel._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:gkebackup/backupChannel:BackupChannel',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    destinationProject = registerOutput<String>('destinationProject');
    destinationProjectId = registerOutput<String>('destinationProjectId');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    etag = registerOutput<String>('etag');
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
    uid = registerOutput<String>('uid');
  }

  /// Creates a typed reference to an existing [BackupChannel] resource.
  BackupChannel.reference(String urn)
    : super(
        'gcp:gkebackup/backupChannel:BackupChannel',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
        isResourceReference: true,
      ) {
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    destinationProject = registerOutput<String>('destinationProject');
    destinationProjectId = registerOutput<String>('destinationProjectId');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    etag = registerOutput<String>('etag');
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
    uid = registerOutput<String>('uid');
  }
}
