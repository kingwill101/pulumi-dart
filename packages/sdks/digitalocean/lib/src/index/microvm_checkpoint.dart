import 'package:pulumi/pulumi.dart' as pulumi;
import 'microvm_checkpoint_args.dart';
import 'microvm_checkpoint_size.dart';
import 'microvm_checkpoint_source.dart';
import 'microvm_checkpoint_state.dart';

/// Provides a DigitalOcean MicroVM checkpoint resource. A checkpoint captures the
/// memory and disk state of a running MicroVM, or holds a container image that was
/// pulled and unpacked but not started. Either kind can be used as the source of a
/// new `digitalocean.Microvm`.
///
/// &gt; **Note:** MicroVMs are in public preview.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const web = new digitalocean.Microvm("web", {
///     name: "example-microvm",
///     region: "nyc3",
///     size: {
///         cpu: 2,
///         memory: 4096,
///     },
///     source: {
///         ociRef: "docker.io/library/nginx:latest",
///     },
/// });
/// const webMicrovmCheckpoint = new digitalocean.MicrovmCheckpoint("web", {
///     microvmId: web.id,
///     name: "web-checkpoint",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// web = digitalocean.Microvm("web",
///     name="example-microvm",
///     region="nyc3",
///     size={
///         "cpu": 2,
///         "memory": 4096,
///     },
///     source={
///         "oci_ref": "docker.io/library/nginx:latest",
///     })
/// web_microvm_checkpoint = digitalocean.MicrovmCheckpoint("web",
///     microvm_id=web.id,
///     name="web-checkpoint")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var web = new DigitalOcean.Microvm("web", new()
///     {
///         Name = "example-microvm",
///         Region = "nyc3",
///         Size = new DigitalOcean.Inputs.MicrovmSizeArgs
///         {
///             Cpu = 2,
///             Memory = 4096,
///         },
///         Source = new DigitalOcean.Inputs.MicrovmSourceArgs
///         {
///             OciRef = "docker.io/library/nginx:latest",
///         },
///     });
///
///     var webMicrovmCheckpoint = new DigitalOcean.MicrovmCheckpoint("web", new()
///     {
///         MicrovmId = web.Id,
///         Name = "web-checkpoint",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-digitalocean/sdk/v4/go/digitalocean"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		web, err := digitalocean.NewMicrovm(ctx, "web", &digitalocean.MicrovmArgs{
/// 			Name:   pulumi.String("example-microvm"),
/// 			Region: pulumi.String("nyc3"),
/// 			Size: &digitalocean.MicrovmSizeArgs{
/// 				Cpu:    pulumi.Int(2),
/// 				Memory: pulumi.Int(4096),
/// 			},
/// 			Source: &digitalocean.MicrovmSourceArgs{
/// 				OciRef: pulumi.String("docker.io/library/nginx:latest"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitalocean.NewMicrovmCheckpoint(ctx, "web", &digitalocean.MicrovmCheckpointArgs{
/// 			MicrovmId: web.ID(),
/// 			Name:      pulumi.String("web-checkpoint"),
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
///     digitalocean = {
///       source = "pulumi/digitalocean"
///     }
///   }
/// }
///
/// resource "digitalocean_microvm" "web" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "example-microvm"
///   region = "nyc3"
///   size {
///     cpu    = 2
///     memory = 4096
///   }
///   source {
///     oci_ref = "docker.io/library/nginx:latest"
///   }
/// }
/// resource "digitalocean_microvm_checkpoint" "web" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   microvm_id = digitalocean_microvm.web.id
///   name       = "web-checkpoint"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.Microvm;
/// import com.pulumi.digitalocean.MicrovmArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmSizeArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmSourceArgs;
/// import com.pulumi.digitalocean.MicrovmCheckpoint;
/// import com.pulumi.digitalocean.MicrovmCheckpointArgs;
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
///         var web = new Microvm("web", MicrovmArgs.builder()
///             .name("example-microvm")
///             .region("nyc3")
///             .size(MicrovmSizeArgs.builder()
///                 .cpu(2)
///                 .memory(4096)
///                 .build())
///             .source(MicrovmSourceArgs.builder()
///                 .ociRef("docker.io/library/nginx:latest")
///                 .build())
///             .build());
///
///         var webMicrovmCheckpoint = new MicrovmCheckpoint("webMicrovmCheckpoint", MicrovmCheckpointArgs.builder()
///             .microvmId(web.id())
///             .name("web-checkpoint")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   web:
///     type: digitalocean:Microvm
///     properties:
///       name: example-microvm
///       region: nyc3
///       size:
///         cpu: 2
///         memory: 4096
///       source:
///         ociRef: docker.io/library/nginx:latest
///   webMicrovmCheckpoint:
///     type: digitalocean:MicrovmCheckpoint
///     name: web
///     properties:
///       microvmId: ${web.id}
///       name: web-checkpoint
/// ```
///
///
///
/// ### From An Image
///
/// A checkpoint prepared from an image fixes the image, region, and size. Each
/// MicroVM created from it starts the container with no image pull, and sets its
/// own environment, entrypoint, command, and ports.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const app = new digitalocean.MicrovmCheckpoint("app", {
///     name: "app-v1",
///     region: "nyc3",
///     sizes: [{
///         cpu: 2,
///         memory: 4096,
///     }],
///     source: {
///         ociRef: "registry.example.com/app:v1",
///         registryCredential: {
///             username: "robot",
///             passwordWo: registryPassword,
///         },
///     },
/// });
/// const appMicrovm = new digitalocean.Microvm("app", {
///     name: "app-1",
///     source: {
///         checkpointId: app.id,
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// app = digitalocean.MicrovmCheckpoint("app",
///     name="app-v1",
///     region="nyc3",
///     sizes=[{
///         "cpu": 2,
///         "memory": 4096,
///     }],
///     source={
///         "oci_ref": "registry.example.com/app:v1",
///         "registry_credential": {
///             "username": "robot",
///             "password_wo": registry_password,
///         },
///     })
/// app_microvm = digitalocean.Microvm("app",
///     name="app-1",
///     source={
///         "checkpoint_id": app.id,
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var app = new DigitalOcean.MicrovmCheckpoint("app", new()
///     {
///         Name = "app-v1",
///         Region = "nyc3",
///         Sizes = new[]
///         {
///             new DigitalOcean.Inputs.MicrovmCheckpointSizeArgs
///             {
///                 Cpu = 2,
///                 Memory = 4096,
///             },
///         },
///         Source = new DigitalOcean.Inputs.MicrovmCheckpointSourceArgs
///         {
///             OciRef = "registry.example.com/app:v1",
///             RegistryCredential = new DigitalOcean.Inputs.MicrovmCheckpointSourceRegistryCredentialArgs
///             {
///                 Username = "robot",
///                 PasswordWo = registryPassword,
///             },
///         },
///     });
///
///     var appMicrovm = new DigitalOcean.Microvm("app", new()
///     {
///         Name = "app-1",
///         Source = new DigitalOcean.Inputs.MicrovmSourceArgs
///         {
///             CheckpointId = app.Id,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-digitalocean/sdk/v4/go/digitalocean"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		app, err := digitalocean.NewMicrovmCheckpoint(ctx, "app", &digitalocean.MicrovmCheckpointArgs{
/// 			Name:   pulumi.String("app-v1"),
/// 			Region: pulumi.String("nyc3"),
/// 			Sizes: digitalocean.MicrovmCheckpointSizeArray{
/// 				&digitalocean.MicrovmCheckpointSizeArgs{
/// 					Cpu:    pulumi.Int(2),
/// 					Memory: pulumi.Int(4096),
/// 				},
/// 			},
/// 			Source: &digitalocean.MicrovmCheckpointSourceArgs{
/// 				OciRef: pulumi.String("registry.example.com/app:v1"),
/// 				RegistryCredential: &digitalocean.MicrovmCheckpointSourceRegistryCredentialArgs{
/// 					Username:   pulumi.String("robot"),
/// 					PasswordWo: pulumi.Any(registryPassword),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitalocean.NewMicrovm(ctx, "app", &digitalocean.MicrovmArgs{
/// 			Name: pulumi.String("app-1"),
/// 			Source: &digitalocean.MicrovmSourceArgs{
/// 				CheckpointId: app.ID(),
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
///     digitalocean = {
///       source = "pulumi/digitalocean"
///     }
///   }
/// }
///
/// resource "digitalocean_microvm_checkpoint" "app" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "app-v1"
///   region = "nyc3"
///   size {
///     cpu    = 2
///     memory = 4096
///   }
///   source {
///     oci_ref = "registry.example.com/app:v1"
///     registry_credential {
///       username    = "robot"
///       password_wo = registryPassword
///     }
///   }
/// }
/// resource "digitalocean_microvm" "app" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "app-1"
///   source {
///     checkpoint_id = digitalocean_microvm_checkpoint.app.id
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.MicrovmCheckpoint;
/// import com.pulumi.digitalocean.MicrovmCheckpointArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmCheckpointSizeArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmCheckpointSourceArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmCheckpointSourceRegistryCredentialArgs;
/// import com.pulumi.digitalocean.Microvm;
/// import com.pulumi.digitalocean.MicrovmArgs;
/// import com.pulumi.digitalocean.inputs.MicrovmSourceArgs;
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
///         var app = new MicrovmCheckpoint("app", MicrovmCheckpointArgs.builder()
///             .name("app-v1")
///             .region("nyc3")
///             .sizes(MicrovmCheckpointSizeArgs.builder()
///                 .cpu(2)
///                 .memory(4096)
///                 .build())
///             .source(MicrovmCheckpointSourceArgs.builder()
///                 .ociRef("registry.example.com/app:v1")
///                 .registryCredential(MicrovmCheckpointSourceRegistryCredentialArgs.builder()
///                     .username("robot")
///                     .passwordWo(registryPassword)
///                     .build())
///                 .build())
///             .build());
///
///         var appMicrovm = new Microvm("appMicrovm", MicrovmArgs.builder()
///             .name("app-1")
///             .source(MicrovmSourceArgs.builder()
///                 .checkpointId(app.id())
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   app:
///     type: digitalocean:MicrovmCheckpoint
///     properties:
///       name: app-v1
///       region: nyc3
///       sizes:
///         - cpu: 2
///           memory: 4096
///       source:
///         ociRef: registry.example.com/app:v1
///         registryCredential:
///           username: robot
///           passwordWo: ${registryPassword}
///   appMicrovm:
///     type: digitalocean:Microvm
///     name: app
///     properties:
///       name: app-1
///       source:
///         checkpointId: ${app.id}
/// ```
///
///
/// ## Import
///
/// A MicroVM checkpoint can be imported using its `id`, e.g.
///
/// ```sh
/// $ pulumi import digitalocean:index/microvmCheckpoint:MicrovmCheckpoint web 506f78a4-e098-11e5-ad9f-000f53306ae1
/// ```
class MicrovmCheckpoint extends pulumi.CustomResource {
  /// The date and time the checkpoint was created.
  late final pulumi.Output<String> createdAt;
  /// The size of the persisted disk image in bytes.
  late final pulumi.Output<int> diskBytes;
  /// Why the checkpoint failed. Set only when `status` is `CHECKPOINT_FAILED`; the same reason is shown in the error when a create fails.
  late final pulumi.Output<String> failureReason;
  /// The size of the persisted memory image in bytes.
  late final pulumi.Output<int> memoryBytes;
  /// The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  late final pulumi.Output<String?> microvmId;
  /// The name of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  late final pulumi.Output<String> microvmName;
  /// A name for the checkpoint. Changing this forces a new checkpoint.
  late final pulumi.Output<String> name;
  /// The image the checkpoint was prepared from. Empty for a checkpoint captured from a MicroVM.
  late final pulumi.Output<String> ociRef;
  /// The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  late final pulumi.Output<String> region;
  /// The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  late final pulumi.Output<List<MicrovmCheckpointSize>> sizes;
  /// The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  late final pulumi.Output<MicrovmCheckpointSource?> source;
  /// The status of the checkpoint, such as `CHECKPOINT_AVAILABLE`.
  late final pulumi.Output<String> status;

  /// Creates a new [MicrovmCheckpoint].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MicrovmCheckpoint]. {@macro pulumi_index_microvm_checkpoint_microvm_checkpoint_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MicrovmCheckpoint(
    String name, {
    MicrovmCheckpointArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'digitalocean:index/microvmCheckpoint:MicrovmCheckpoint',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '4.88.0').merge(options),
        ) {
    createdAt = registerOutput<String>('createdAt');
    diskBytes = registerOutput<int>('diskBytes');
    failureReason = registerOutput<String>('failureReason');
    memoryBytes = registerOutput<int>('memoryBytes');
    microvmId = registerOutput<String?>('microvmId');
    microvmName = registerOutput<String>('microvmName');
    this.name = registerOutput<String>('name');
    ociRef = registerOutput<String>('ociRef');
    region = registerOutput<String>('region');
    sizes = registerOutput<List<MicrovmCheckpointSize>>('sizes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<MicrovmCheckpointSize>(guardedValue, (value) => MicrovmCheckpointSize.fromMap((value as Map).cast<String, dynamic>())); });
    source = registerOutput<MicrovmCheckpointSource?>('source', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return MicrovmCheckpointSource.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    status = registerOutput<String>('status');
  }

  /// Gets an existing [MicrovmCheckpoint] resource's state with the given [name] and [id].
  static MicrovmCheckpoint get(
    String name,
    pulumi.Input<String> id, {
    MicrovmCheckpointState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return MicrovmCheckpoint._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  MicrovmCheckpoint._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'digitalocean:index/microvmCheckpoint:MicrovmCheckpoint',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    createdAt = registerOutput<String>('createdAt');
    diskBytes = registerOutput<int>('diskBytes');
    failureReason = registerOutput<String>('failureReason');
    memoryBytes = registerOutput<int>('memoryBytes');
    microvmId = registerOutput<String?>('microvmId');
    microvmName = registerOutput<String>('microvmName');
    this.name = registerOutput<String>('name');
    ociRef = registerOutput<String>('ociRef');
    region = registerOutput<String>('region');
    sizes = registerOutput<List<MicrovmCheckpointSize>>('sizes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<MicrovmCheckpointSize>(guardedValue, (value) => MicrovmCheckpointSize.fromMap((value as Map).cast<String, dynamic>())); });
    source = registerOutput<MicrovmCheckpointSource?>('source', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return MicrovmCheckpointSource.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    status = registerOutput<String>('status');
  }

  /// Creates a typed reference to an existing [MicrovmCheckpoint] resource.
  MicrovmCheckpoint.reference(String urn)
    : super(
        'digitalocean:index/microvmCheckpoint:MicrovmCheckpoint',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    diskBytes = registerOutput<int>('diskBytes');
    failureReason = registerOutput<String>('failureReason');
    memoryBytes = registerOutput<int>('memoryBytes');
    microvmId = registerOutput<String?>('microvmId');
    microvmName = registerOutput<String>('microvmName');
    this.name = registerOutput<String>('name');
    ociRef = registerOutput<String>('ociRef');
    region = registerOutput<String>('region');
    sizes = registerOutput<List<MicrovmCheckpointSize>>('sizes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<MicrovmCheckpointSize>(guardedValue, (value) => MicrovmCheckpointSize.fromMap((value as Map).cast<String, dynamic>())); });
    source = registerOutput<MicrovmCheckpointSource?>('source', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return MicrovmCheckpointSource.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    status = registerOutput<String>('status');
  }
}
