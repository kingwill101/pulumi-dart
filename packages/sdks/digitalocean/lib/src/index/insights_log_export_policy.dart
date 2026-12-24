import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_log_export_policy_args.dart';
import 'insights_log_export_policy_state.dart';

/// Provides a DigitalOcean Insights log export policy. A policy selects a team's
/// logs in one region and sends them to a log export destination.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const example = new digitalocean.InsightsLogExportDestination("example", {
///     name: "production-otlp",
///     endpoint: "https://otlp.example.com/otlp",
///     headers: [{
///         name: "Authorization",
///         value: `Bearer ${otlpToken}`,
///         secret: true,
///     }],
/// });
/// const web = new digitalocean.Droplet("web", {
///     image: "ubuntu-24-04-x64",
///     name: "web-1",
///     region: digitalocean.Region.NYC1,
///     size: digitalocean.DropletSlug.DropletS1VCPU1GB,
/// });
/// const exampleInsightsLogExportPolicy = new digitalocean.InsightsLogExportPolicy("example", {
///     name: "nyc1-droplet-logs",
///     destinationUuid: example.uuid,
///     region: "nyc1",
///     enabled: true,
///     resourceUrns: [pulumi.interpolate`do:droplet:${web.id}`],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// example = digitalocean.InsightsLogExportDestination("example",
///     name="production-otlp",
///     endpoint="https://otlp.example.com/otlp",
///     headers=[{
///         "name": "Authorization",
///         "value": f"Bearer {otlp_token}",
///         "secret": True,
///     }])
/// web = digitalocean.Droplet("web",
///     image="ubuntu-24-04-x64",
///     name="web-1",
///     region=digitalocean.Region.NYC1,
///     size=digitalocean.DropletSlug.DROPLET_S1_VCPU1_GB)
/// example_insights_log_export_policy = digitalocean.InsightsLogExportPolicy("example",
///     name="nyc1-droplet-logs",
///     destination_uuid=example.uuid,
///     region="nyc1",
///     enabled=True,
///     resource_urns=[web.id.apply(lambda id: f"do:droplet:{id}")])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new DigitalOcean.InsightsLogExportDestination("example", new()
///     {
///         Name = "production-otlp",
///         Endpoint = "https://otlp.example.com/otlp",
///         Headers = new[]
///         {
///             new DigitalOcean.Inputs.InsightsLogExportDestinationHeaderArgs
///             {
///                 Name = "Authorization",
///                 Value = $"Bearer {otlpToken}",
///                 Secret = true,
///             },
///         },
///     });
///
///     var web = new DigitalOcean.Droplet("web", new()
///     {
///         Image = "ubuntu-24-04-x64",
///         Name = "web-1",
///         Region = DigitalOcean.Region.NYC1,
///         Size = DigitalOcean.DropletSlug.DropletS1VCPU1GB,
///     });
///
///     var exampleInsightsLogExportPolicy = new DigitalOcean.InsightsLogExportPolicy("example", new()
///     {
///         Name = "nyc1-droplet-logs",
///         DestinationUuid = example.Uuid,
///         Region = "nyc1",
///         Enabled = true,
///         ResourceUrns = new[]
///         {
///             web.Id.Apply(id => $"do:droplet:{id}"),
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"fmt"
///
/// 	"github.com/pulumi/pulumi-digitalocean/sdk/v4/go/digitalocean"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := digitalocean.NewInsightsLogExportDestination(ctx, "example", &digitalocean.InsightsLogExportDestinationArgs{
/// 			Name:     pulumi.String("production-otlp"),
/// 			Endpoint: pulumi.String("https://otlp.example.com/otlp"),
/// 			Headers: digitalocean.InsightsLogExportDestinationHeaderArray{
/// 				&digitalocean.InsightsLogExportDestinationHeaderArgs{
/// 					Name:   pulumi.String("Authorization"),
/// 					Value:  pulumi.Sprintf("Bearer %v", otlpToken),
/// 					Secret: pulumi.Bool(true),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		web, err := digitalocean.NewDroplet(ctx, "web", &digitalocean.DropletArgs{
/// 			Image:  pulumi.String("ubuntu-24-04-x64"),
/// 			Name:   pulumi.String("web-1"),
/// 			Region: pulumi.String(digitalocean.RegionNYC1),
/// 			Size:   pulumi.String(digitalocean.DropletSlugDropletS1VCPU1GB),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitalocean.NewInsightsLogExportPolicy(ctx, "example", &digitalocean.InsightsLogExportPolicyArgs{
/// 			Name:            pulumi.String("nyc1-droplet-logs"),
/// 			DestinationUuid: example.Uuid,
/// 			Region:          pulumi.String("nyc1"),
/// 			Enabled:         pulumi.Bool(true),
/// 			ResourceUrns: pulumi.StringArray{
/// 				web.ID().ApplyT(func(id pulumi.ID) (string, error) {
/// 					return fmt.Sprintf("do:droplet:%v", id), nil
/// 				}).(pulumi.StringOutput),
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
/// resource "digitalocean_insights_log_export_destination" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name     = "production-otlp"
///   endpoint = "https://otlp.example.com/otlp"
///   header {
///     name   = "Authorization"
///     value  ="Bearer ${otlpToken}"
///     secret = true
///   }
/// }
/// resource "digitalocean_insights_log_export_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name             = "nyc1-droplet-logs"
///   destination_uuid = digitalocean_insights_log_export_destination.example.uuid
///   region           = "nyc1"
///   enabled          = true
///   resource_urns    = ["do:droplet:${digitalocean_droplet.web.id}"]
/// }
/// resource "digitalocean_droplet" "web" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   image  = "ubuntu-24-04-x64"
///   name   = "web-1"
///   region = "nyc1"
///   size   = "s-1vcpu-1gb"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.InsightsLogExportDestination;
/// import com.pulumi.digitalocean.InsightsLogExportDestinationArgs;
/// import com.pulumi.digitalocean.inputs.InsightsLogExportDestinationHeaderArgs;
/// import com.pulumi.digitalocean.Droplet;
/// import com.pulumi.digitalocean.DropletArgs;
/// import com.pulumi.digitalocean.InsightsLogExportPolicy;
/// import com.pulumi.digitalocean.InsightsLogExportPolicyArgs;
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
///         var example = new InsightsLogExportDestination("example", InsightsLogExportDestinationArgs.builder()
///             .name("production-otlp")
///             .endpoint("https://otlp.example.com/otlp")
///             .headers(InsightsLogExportDestinationHeaderArgs.builder()
///                 .name("Authorization")
///                 .value(String.format("Bearer %s", otlpToken))
///                 .secret(true)
///                 .build())
///             .build());
///
///         var web = new Droplet("web", DropletArgs.builder()
///             .image("ubuntu-24-04-x64")
///             .name("web-1")
///             .region(com.pulumi.digitalocean.enums.Region.NYC1)
///             .size(com.pulumi.digitalocean.enums.DropletSlug.DropletS1VCPU1GB)
///             .build());
///
///         var exampleInsightsLogExportPolicy = new InsightsLogExportPolicy("exampleInsightsLogExportPolicy", InsightsLogExportPolicyArgs.builder()
///             .name("nyc1-droplet-logs")
///             .destinationUuid(example.uuid())
///             .region("nyc1")
///             .enabled(true)
///             .resourceUrns(web.id().applyValue(_id -> String.format("do:droplet:%s", _id)))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: digitalocean:InsightsLogExportDestination
///     properties:
///       name: production-otlp
///       endpoint: https://otlp.example.com/otlp
///       headers:
///         - name: Authorization
///           value: Bearer ${otlpToken}
///           secret: true
///   exampleInsightsLogExportPolicy:
///     type: digitalocean:InsightsLogExportPolicy
///     name: example
///     properties:
///       name: nyc1-droplet-logs
///       destinationUuid: ${example.uuid}
///       region: nyc1
///       enabled: true
///       resourceUrns:
///         - do:droplet:${web.id}
///   web:
///     type: digitalocean:Droplet
///     properties:
///       image: ubuntu-24-04-x64
///       name: web-1
///       region: nyc1
///       size: s-1vcpu-1gb
/// ```
///
///
/// ### Export all logs in a region
///
/// Omit `resourceUrns` (or set it to an empty list) to select all logs of the team
/// in the region.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const allNyc1 = new digitalocean.InsightsLogExportPolicy("all_nyc1", {
///     name: "nyc1-all-logs",
///     destinationUuid: example.uuid,
///     region: "nyc1",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// all_nyc1 = digitalocean.InsightsLogExportPolicy("all_nyc1",
///     name="nyc1-all-logs",
///     destination_uuid=example["uuid"],
///     region="nyc1")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var allNyc1 = new DigitalOcean.InsightsLogExportPolicy("all_nyc1", new()
///     {
///         Name = "nyc1-all-logs",
///         DestinationUuid = example.Uuid,
///         Region = "nyc1",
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
/// 		_, err := digitalocean.NewInsightsLogExportPolicy(ctx, "all_nyc1", &digitalocean.InsightsLogExportPolicyArgs{
/// 			Name:            pulumi.String("nyc1-all-logs"),
/// 			DestinationUuid: pulumi.Any(example.Uuid),
/// 			Region:          pulumi.String("nyc1"),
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
/// resource "digitalocean_insights_log_export_policy" "all_nyc1" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name             = "nyc1-all-logs"
///   destination_uuid = example.uuid
///   region           = "nyc1"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.InsightsLogExportPolicy;
/// import com.pulumi.digitalocean.InsightsLogExportPolicyArgs;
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
///         var allNyc1 = new InsightsLogExportPolicy("allNyc1", InsightsLogExportPolicyArgs.builder()
///             .name("nyc1-all-logs")
///             .destinationUuid(example.get("uuid"))
///             .region("nyc1")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   allNyc1:
///     type: digitalocean:InsightsLogExportPolicy
///     name: all_nyc1
///     properties:
///       name: nyc1-all-logs
///       destinationUuid: ${example.uuid}
///       region: nyc1
/// ```
///
///
/// ## Import
///
/// Log export policies can be imported using the policy `uuid`, e.g.
///
/// ```sh
/// $ pulumi import digitalocean:index/insightsLogExportPolicy:InsightsLogExportPolicy example 3f2504e0-4f89-41d3-9a0c-0305e82c3301
/// ```
class InsightsLogExportPolicy extends pulumi.CustomResource {
  /// The time the policy was created.
  late final pulumi.Output<String> createdAt;

  /// The UUID of the log export destination that receives the logs.
  late final pulumi.Output<String> destinationUuid;

  /// Whether logs are exported by this policy. Defaults to `true`.
  late final pulumi.Output<bool?> enabled;

  /// The policy's display name. Must be unique within the team.
  late final pulumi.Output<String> name;

  /// The region whose logs are exported. Changing this forces a new resource.
  late final pulumi.Output<String> region;

  /// Resource URNs whose logs are exported (for example
  /// `do:droplet:12345`). Empty selects all logs of the team in the region. At most 100 URNs.
  ///
  /// &gt; On update, `resourceUrns` always replaces the stored list. Clearing it selects
  /// all logs in the region.
  late final pulumi.Output<List<String>?> resourceUrns;

  /// The time the policy was last updated.
  late final pulumi.Output<String> updatedAt;

  /// The UUID of the policy.
  late final pulumi.Output<String> uuid;

  /// Creates a new [InsightsLogExportPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InsightsLogExportPolicy]. {@macro pulumi_index_insights_log_export_policy_insights_log_export_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InsightsLogExportPolicy(
    String name, {
    InsightsLogExportPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/insightsLogExportPolicy:InsightsLogExportPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '4.89.0').merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    destinationUuid = registerOutput<String>('destinationUuid');
    enabled = registerOutput<bool?>('enabled');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    resourceUrns = registerOutput<List<String>?>(
      'resourceUrns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }

  /// Gets an existing [InsightsLogExportPolicy] resource's state with the given [name] and [id].
  static InsightsLogExportPolicy get(
    String name,
    pulumi.Input<String> id, {
    InsightsLogExportPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return InsightsLogExportPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  InsightsLogExportPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/insightsLogExportPolicy:InsightsLogExportPolicy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    destinationUuid = registerOutput<String>('destinationUuid');
    enabled = registerOutput<bool?>('enabled');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    resourceUrns = registerOutput<List<String>?>(
      'resourceUrns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }

  /// Creates a typed reference to an existing [InsightsLogExportPolicy] resource.
  InsightsLogExportPolicy.reference(String urn)
    : super(
        'digitalocean:index/insightsLogExportPolicy:InsightsLogExportPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    destinationUuid = registerOutput<String>('destinationUuid');
    enabled = registerOutput<bool?>('enabled');
    name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    resourceUrns = registerOutput<List<String>?>(
      'resourceUrns',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }
}
