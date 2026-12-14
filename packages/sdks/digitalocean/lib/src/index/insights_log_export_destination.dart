import 'package:pulumi/pulumi.dart' as pulumi;
import 'insights_log_export_destination_args.dart';
import 'insights_log_export_destination_header.dart';
import 'insights_log_export_destination_state.dart';
import 'insights_log_export_destination_status.dart';

/// Provides a DigitalOcean Insights log export destination. A destination is an
/// HTTPS OTLP/HTTP endpoint that receives exported logs.
///
/// &gt; **Note:** The exporter appends `/v1/logs` to the endpoint. Do not include
/// `/v1/logs` in the URL, and do not put credentials in the URL — use `header`
/// blocks instead.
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
///     enabled: true,
///     headers: [
///         {
///             name: "Authorization",
///             value: `Bearer ${otlpToken}`,
///             secret: true,
///         },
///         {
///             name: "X-Scope-OrgID",
///             value: "tenant-1",
///         },
///     ],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// example = digitalocean.InsightsLogExportDestination("example",
///     name="production-otlp",
///     endpoint="https://otlp.example.com/otlp",
///     enabled=True,
///     headers=[
///         {
///             "name": "Authorization",
///             "value": f"Bearer {otlp_token}",
///             "secret": True,
///         },
///         {
///             "name": "X-Scope-OrgID",
///             "value": "tenant-1",
///         },
///     ])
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
///         Enabled = true,
///         Headers = new[]
///         {
///             new DigitalOcean.Inputs.InsightsLogExportDestinationHeaderArgs
///             {
///                 Name = "Authorization",
///                 Value = $"Bearer {otlpToken}",
///                 Secret = true,
///             },
///             new DigitalOcean.Inputs.InsightsLogExportDestinationHeaderArgs
///             {
///                 Name = "X-Scope-OrgID",
///                 Value = "tenant-1",
///             },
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
/// 		_, err := digitalocean.NewInsightsLogExportDestination(ctx, "example", &digitalocean.InsightsLogExportDestinationArgs{
/// 			Name:     pulumi.String("production-otlp"),
/// 			Endpoint: pulumi.String("https://otlp.example.com/otlp"),
/// 			Enabled:  pulumi.Bool(true),
/// 			Headers: digitalocean.InsightsLogExportDestinationHeaderArray{
/// 				&digitalocean.InsightsLogExportDestinationHeaderArgs{
/// 					Name:   pulumi.String("Authorization"),
/// 					Value:  pulumi.Sprintf("Bearer %v", otlpToken),
/// 					Secret: pulumi.Bool(true),
/// 				},
/// 				&digitalocean.InsightsLogExportDestinationHeaderArgs{
/// 					Name:  pulumi.String("X-Scope-OrgID"),
/// 					Value: pulumi.String("tenant-1"),
/// 				},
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
///   enabled  = true
///   header {
///     name   = "Authorization"
///     value  ="Bearer ${otlpToken}"
///     secret = true
///   }
///   header {
///     name  = "X-Scope-OrgID"
///     value = "tenant-1"
///   }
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
///             .enabled(true)
///             .headers(
///                 InsightsLogExportDestinationHeaderArgs.builder()
///                     .name("Authorization")
///                     .value(String.format("Bearer %s", otlpToken))
///                     .secret(true)
///                     .build(),
///                 InsightsLogExportDestinationHeaderArgs.builder()
///                     .name("X-Scope-OrgID")
///                     .value("tenant-1")
///                     .build())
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
///       enabled: true
///       headers:
///         - name: Authorization
///           value: Bearer ${otlpToken}
///           secret: true
///         - name: X-Scope-OrgID
///           value: tenant-1
/// ```
///
///
/// ## Import
///
/// Log export destinations can be imported using the destination `uuid`, e.g.
///
/// ```sh
/// $ pulumi import digitalocean:index/insightsLogExportDestination:InsightsLogExportDestination example 7c9e6679-7425-40de-944b-e07fc1f90ae7
/// ```
///
/// After import, secret header values are not available from the API. If you add the
/// real secret `value` to configuration, the next apply will overwrite the stored
/// credential with that value. To keep the existing stored secret after import,
/// omit the header block's `value` (or set it to `""`) with `secret = true` until
/// you intentionally rotate it.
class InsightsLogExportDestination extends pulumi.CustomResource {
  /// The time the destination was created.
  late final pulumi.Output<String> createdAt;
  /// Whether logs are sent to this destination. Defaults to `true`.
  late final pulumi.Output<bool?> enabled;
  /// The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  late final pulumi.Output<String> endpoint;
  /// One or more headers sent with each export request. At most 20 headers.
  late final pulumi.Output<List<InsightsLogExportDestinationHeader>?> headers;
  /// The destination's display name. Must be unique within the team.
  late final pulumi.Output<String> name;
  /// Delivery status of the destination.
  late final pulumi.Output<List<InsightsLogExportDestinationStatus>> statuses;
  /// The time the destination was last updated.
  late final pulumi.Output<String> updatedAt;
  /// The UUID of the destination.
  late final pulumi.Output<String> uuid;

  /// Creates a new [InsightsLogExportDestination].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InsightsLogExportDestination]. {@macro pulumi_index_insights_log_export_destination_insights_log_export_destination_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InsightsLogExportDestination(
    String name, {
    InsightsLogExportDestinationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'digitalocean:index/insightsLogExportDestination:InsightsLogExportDestination',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '4.87.0').merge(options),
        ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool?>('enabled');
    endpoint = registerOutput<String>('endpoint');
    headers = registerOutput<List<InsightsLogExportDestinationHeader>?>('headers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationHeader>(guardedValue, (value) => InsightsLogExportDestinationHeader.fromMap((value as Map).cast<String, dynamic>())); });
    this.name = registerOutput<String>('name');
    statuses = registerOutput<List<InsightsLogExportDestinationStatus>>('statuses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationStatus>(guardedValue, (value) => InsightsLogExportDestinationStatus.fromMap((value as Map).cast<String, dynamic>())); });
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }

  /// Gets an existing [InsightsLogExportDestination] resource's state with the given [name] and [id].
  static InsightsLogExportDestination get(
    String name,
    pulumi.Input<String> id, {
    InsightsLogExportDestinationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return InsightsLogExportDestination._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  InsightsLogExportDestination._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'digitalocean:index/insightsLogExportDestination:InsightsLogExportDestination',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool?>('enabled');
    endpoint = registerOutput<String>('endpoint');
    headers = registerOutput<List<InsightsLogExportDestinationHeader>?>('headers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationHeader>(guardedValue, (value) => InsightsLogExportDestinationHeader.fromMap((value as Map).cast<String, dynamic>())); });
    this.name = registerOutput<String>('name');
    statuses = registerOutput<List<InsightsLogExportDestinationStatus>>('statuses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationStatus>(guardedValue, (value) => InsightsLogExportDestinationStatus.fromMap((value as Map).cast<String, dynamic>())); });
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }

  /// Creates a typed reference to an existing [InsightsLogExportDestination] resource.
  InsightsLogExportDestination.reference(String urn)
    : super(
        'digitalocean:index/insightsLogExportDestination:InsightsLogExportDestination',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool?>('enabled');
    endpoint = registerOutput<String>('endpoint');
    headers = registerOutput<List<InsightsLogExportDestinationHeader>?>('headers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationHeader>(guardedValue, (value) => InsightsLogExportDestinationHeader.fromMap((value as Map).cast<String, dynamic>())); });
    this.name = registerOutput<String>('name');
    statuses = registerOutput<List<InsightsLogExportDestinationStatus>>('statuses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InsightsLogExportDestinationStatus>(guardedValue, (value) => InsightsLogExportDestinationStatus.fromMap((value as Map).cast<String, dynamic>())); });
    updatedAt = registerOutput<String>('updatedAt');
    uuid = registerOutput<String>('uuid');
  }
}
