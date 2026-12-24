import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_exchange_args.dart';
import 'data_exchange_sharing_environment_config.dart';
import 'data_exchange_state.dart';

/// A Bigquery Analytics Hub data exchange
///
///
/// To get more information about DataExchange, see:
///
/// * [API documentation](https://cloud.google.com/bigquery/docs/reference/analytics-hub/rest/v1/projects.locations.dataExchanges)
/// * How-to Guides
/// * [Official Documentation](https://cloud.google.com/bigquery/docs/analytics-hub-introduction)
///
///
/// ## Example Usage
///
/// ### Bigquery Analyticshub Data Exchange Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const dataExchange = new gcp.bigqueryanalyticshub.DataExchange("data_exchange", {
///     location: "US",
///     dataExchangeId: "my_data_exchange",
///     displayName: "my_data_exchange",
///     description: "example data exchange",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// data_exchange = gcp.bigqueryanalyticshub.DataExchange("data_exchange",
///     location="US",
///     data_exchange_id="my_data_exchange",
///     display_name="my_data_exchange",
///     description="example data exchange")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var dataExchange = new Gcp.BigQueryAnalyticsHub.DataExchange("data_exchange", new()
///     {
///         Location = "US",
///         DataExchangeId = "my_data_exchange",
///         DisplayName = "my_data_exchange",
///         Description = "example data exchange",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/bigqueryanalyticshub"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := bigqueryanalyticshub.NewDataExchange(ctx, "data_exchange", &bigqueryanalyticshub.DataExchangeArgs{
/// 			Location:       pulumi.String("US"),
/// 			DataExchangeId: pulumi.String("my_data_exchange"),
/// 			DisplayName:    pulumi.String("my_data_exchange"),
/// 			Description:    pulumi.String("example data exchange"),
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
/// resource "gcp_bigqueryanalyticshub_data_exchange" "data_exchange" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   location         = "US"
///   data_exchange_id = "my_data_exchange"
///   display_name     = "my_data_exchange"
///   description      = "example data exchange"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchange;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchangeArgs;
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
///         var dataExchange = new DataExchange("dataExchange", DataExchangeArgs.builder()
///             .location("US")
///             .dataExchangeId("my_data_exchange")
///             .displayName("my_data_exchange")
///             .description("example data exchange")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   dataExchange:
///     type: gcp:bigqueryanalyticshub:DataExchange
///     name: data_exchange
///     properties:
///       location: US
///       dataExchangeId: my_data_exchange
///       displayName: my_data_exchange
///       description: example data exchange
/// ```
///
///
/// ### Bigquery Analyticshub Data Exchange Dcr
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const dataExchange = new gcp.bigqueryanalyticshub.DataExchange("data_exchange", {
///     location: "US",
///     dataExchangeId: "dcr_data_exchange",
///     displayName: "dcr_data_exchange",
///     description: "example dcr data exchange",
///     sharingEnvironmentConfig: {
///         dcrExchangeConfig: {},
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// data_exchange = gcp.bigqueryanalyticshub.DataExchange("data_exchange",
///     location="US",
///     data_exchange_id="dcr_data_exchange",
///     display_name="dcr_data_exchange",
///     description="example dcr data exchange",
///     sharing_environment_config={
///         "dcr_exchange_config": {},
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
///     var dataExchange = new Gcp.BigQueryAnalyticsHub.DataExchange("data_exchange", new()
///     {
///         Location = "US",
///         DataExchangeId = "dcr_data_exchange",
///         DisplayName = "dcr_data_exchange",
///         Description = "example dcr data exchange",
///         SharingEnvironmentConfig = new Gcp.BigQueryAnalyticsHub.Inputs.DataExchangeSharingEnvironmentConfigArgs
///         {
///             DcrExchangeConfig = null,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/bigqueryanalyticshub"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := bigqueryanalyticshub.NewDataExchange(ctx, "data_exchange", &bigqueryanalyticshub.DataExchangeArgs{
/// 			Location:       pulumi.String("US"),
/// 			DataExchangeId: pulumi.String("dcr_data_exchange"),
/// 			DisplayName:    pulumi.String("dcr_data_exchange"),
/// 			Description:    pulumi.String("example dcr data exchange"),
/// 			SharingEnvironmentConfig: &bigqueryanalyticshub.DataExchangeSharingEnvironmentConfigArgs{
/// 				DcrExchangeConfig: &bigqueryanalyticshub.DataExchangeSharingEnvironmentConfigDcrExchangeConfigArgs{},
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
/// resource "gcp_bigqueryanalyticshub_data_exchange" "data_exchange" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   location         = "US"
///   data_exchange_id = "dcr_data_exchange"
///   display_name     = "dcr_data_exchange"
///   description      = "example dcr data exchange"
///   sharing_environment_config = {
///     dcr_exchange_config = {}
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchange;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchangeArgs;
/// import com.pulumi.gcp.bigqueryanalyticshub.inputs.DataExchangeSharingEnvironmentConfigArgs;
/// import com.pulumi.gcp.bigqueryanalyticshub.inputs.DataExchangeSharingEnvironmentConfigDcrExchangeConfigArgs;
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
///         var dataExchange = new DataExchange("dataExchange", DataExchangeArgs.builder()
///             .location("US")
///             .dataExchangeId("dcr_data_exchange")
///             .displayName("dcr_data_exchange")
///             .description("example dcr data exchange")
///             .sharingEnvironmentConfig(DataExchangeSharingEnvironmentConfigArgs.builder()
///                 .dcrExchangeConfig(DataExchangeSharingEnvironmentConfigDcrExchangeConfigArgs.builder()
///                     .build())
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   dataExchange:
///     type: gcp:bigqueryanalyticshub:DataExchange
///     name: data_exchange
///     properties:
///       location: US
///       dataExchangeId: dcr_data_exchange
///       displayName: dcr_data_exchange
///       description: example dcr data exchange
///       sharingEnvironmentConfig:
///         dcrExchangeConfig: {}
/// ```
///
///
/// ### Bigquery Analyticshub Data Exchange Log Linked Dataset Query User
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const dataExchange = new gcp.bigqueryanalyticshub.DataExchange("data_exchange", {
///     location: "US",
///     dataExchangeId: "tf_test_log_email_data_exchange",
///     displayName: "tf_test_log_email_data_exchange",
///     description: "Example for log email test for data exchange",
///     logLinkedDatasetQueryUserEmail: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// data_exchange = gcp.bigqueryanalyticshub.DataExchange("data_exchange",
///     location="US",
///     data_exchange_id="tf_test_log_email_data_exchange",
///     display_name="tf_test_log_email_data_exchange",
///     description="Example for log email test for data exchange",
///     log_linked_dataset_query_user_email=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var dataExchange = new Gcp.BigQueryAnalyticsHub.DataExchange("data_exchange", new()
///     {
///         Location = "US",
///         DataExchangeId = "tf_test_log_email_data_exchange",
///         DisplayName = "tf_test_log_email_data_exchange",
///         Description = "Example for log email test for data exchange",
///         LogLinkedDatasetQueryUserEmail = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/bigqueryanalyticshub"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := bigqueryanalyticshub.NewDataExchange(ctx, "data_exchange", &bigqueryanalyticshub.DataExchangeArgs{
/// 			Location:                       pulumi.String("US"),
/// 			DataExchangeId:                 pulumi.String("tf_test_log_email_data_exchange"),
/// 			DisplayName:                    pulumi.String("tf_test_log_email_data_exchange"),
/// 			Description:                    pulumi.String("Example for log email test for data exchange"),
/// 			LogLinkedDatasetQueryUserEmail: pulumi.Bool(true),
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
/// resource "gcp_bigqueryanalyticshub_data_exchange" "data_exchange" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   location                            = "US"
///   data_exchange_id                    = "tf_test_log_email_data_exchange"
///   display_name                        = "tf_test_log_email_data_exchange"
///   description                         = "Example for log email test for data exchange"
///   log_linked_dataset_query_user_email = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchange;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchangeArgs;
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
///         var dataExchange = new DataExchange("dataExchange", DataExchangeArgs.builder()
///             .location("US")
///             .dataExchangeId("tf_test_log_email_data_exchange")
///             .displayName("tf_test_log_email_data_exchange")
///             .description("Example for log email test for data exchange")
///             .logLinkedDatasetQueryUserEmail(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   dataExchange:
///     type: gcp:bigqueryanalyticshub:DataExchange
///     name: data_exchange
///     properties:
///       location: US
///       dataExchangeId: tf_test_log_email_data_exchange
///       displayName: tf_test_log_email_data_exchange
///       description: Example for log email test for data exchange
///       logLinkedDatasetQueryUserEmail: true
/// ```
///
///
/// ### Bigquery Analyticshub Public Data Exchange
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const dataExchange = new gcp.bigqueryanalyticshub.DataExchange("data_exchange", {
///     location: "US",
///     dataExchangeId: "public_data_exchange",
///     displayName: "public_data_exchange",
///     description: "Example for public data exchange",
///     discoveryType: "DISCOVERY_TYPE_PUBLIC",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// data_exchange = gcp.bigqueryanalyticshub.DataExchange("data_exchange",
///     location="US",
///     data_exchange_id="public_data_exchange",
///     display_name="public_data_exchange",
///     description="Example for public data exchange",
///     discovery_type="DISCOVERY_TYPE_PUBLIC")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var dataExchange = new Gcp.BigQueryAnalyticsHub.DataExchange("data_exchange", new()
///     {
///         Location = "US",
///         DataExchangeId = "public_data_exchange",
///         DisplayName = "public_data_exchange",
///         Description = "Example for public data exchange",
///         DiscoveryType = "DISCOVERY_TYPE_PUBLIC",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/bigqueryanalyticshub"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := bigqueryanalyticshub.NewDataExchange(ctx, "data_exchange", &bigqueryanalyticshub.DataExchangeArgs{
/// 			Location:       pulumi.String("US"),
/// 			DataExchangeId: pulumi.String("public_data_exchange"),
/// 			DisplayName:    pulumi.String("public_data_exchange"),
/// 			Description:    pulumi.String("Example for public data exchange"),
/// 			DiscoveryType:  pulumi.String("DISCOVERY_TYPE_PUBLIC"),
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
/// resource "gcp_bigqueryanalyticshub_data_exchange" "data_exchange" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   location         = "US"
///   data_exchange_id = "public_data_exchange"
///   display_name     = "public_data_exchange"
///   description      = "Example for public data exchange"
///   discovery_type   = "DISCOVERY_TYPE_PUBLIC"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchange;
/// import com.pulumi.gcp.bigqueryanalyticshub.DataExchangeArgs;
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
///         var dataExchange = new DataExchange("dataExchange", DataExchangeArgs.builder()
///             .location("US")
///             .dataExchangeId("public_data_exchange")
///             .displayName("public_data_exchange")
///             .description("Example for public data exchange")
///             .discoveryType("DISCOVERY_TYPE_PUBLIC")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   dataExchange:
///     type: gcp:bigqueryanalyticshub:DataExchange
///     name: data_exchange
///     properties:
///       location: US
///       dataExchangeId: public_data_exchange
///       displayName: public_data_exchange
///       description: Example for public data exchange
///       discoveryType: DISCOVERY_TYPE_PUBLIC
/// ```
///
///
/// ## Import
///
/// DataExchange can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/dataExchanges/{{data_exchange_id}}`
/// * `{{project}}/{{location}}/{{data_exchange_id}}`
/// * `{{location}}/{{data_exchange_id}}`
/// * `{{data_exchange_id}}`
///
///
/// When using the `pulumi import` command, DataExchange can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:bigqueryanalyticshub/dataExchange:DataExchange default projects/{{project}}/locations/{{location}}/dataExchanges/{{data_exchange_id}}
/// $ pulumi import gcp:bigqueryanalyticshub/dataExchange:DataExchange default {{project}}/{{location}}/{{data_exchange_id}}
/// $ pulumi import gcp:bigqueryanalyticshub/dataExchange:DataExchange default {{location}}/{{data_exchange_id}}
/// $ pulumi import gcp:bigqueryanalyticshub/dataExchange:DataExchange default {{data_exchange_id}}
/// ```
class DataExchange extends pulumi.CustomResource {
  /// The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces.
  late final pulumi.Output<String> dataExchangeId;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// Description of the data exchange.
  late final pulumi.Output<String?> description;

  /// Type of discovery on the discovery page for all the listings under this exchange. Cannot be set for a Data Clean Room. Updating this field also updates (overwrites) the discoveryType field for all the listings under this exchange.
  /// Possible values are: `DISCOVERY_TYPE_PRIVATE`, `DISCOVERY_TYPE_PUBLIC`.
  late final pulumi.Output<String> discoveryType;

  /// Human-readable display name of the data exchange. The display name must contain only Unicode letters, numbers (0-9), underscores (_), dashes (-), spaces ( ), and must not start or end with spaces.
  late final pulumi.Output<String> displayName;

  /// Documentation describing the data exchange.
  late final pulumi.Output<String?> documentation;

  /// Base64 encoded image representing the data exchange.
  late final pulumi.Output<String?> icon;

  /// Number of listings contained in the data exchange.
  late final pulumi.Output<int> listingCount;

  /// The name of the location this data exchange.
  late final pulumi.Output<String> location;

  /// If true, subscriber email logging is enabled and all queries on the linked dataset will log the email address of the querying user. Once enabled, this setting cannot be turned off.
  late final pulumi.Output<bool?> logLinkedDatasetQueryUserEmail;

  /// The resource name of the data exchange, for example:
  /// "projects/myproject/locations/US/dataExchanges/123"
  late final pulumi.Output<String> name;

  /// Email or URL of the primary point of contact of the data exchange.
  late final pulumi.Output<String?> primaryContact;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// Configurable data sharing environment option for a data exchange.
  /// This field is required for data clean room exchanges.
  /// Structure is documented below.
  late final pulumi.Output<DataExchangeSharingEnvironmentConfig>
  sharingEnvironmentConfig;

  /// Creates a new [DataExchange].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DataExchange]. {@macro pulumi_bigqueryanalyticshub_data_exchange_data_exchange_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DataExchange(
    String name, {
    DataExchangeArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:bigqueryanalyticshub/dataExchange:DataExchange',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
       ) {
    dataExchangeId = registerOutput<String>('dataExchangeId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    discoveryType = registerOutput<String>('discoveryType');
    displayName = registerOutput<String>('displayName');
    documentation = registerOutput<String?>('documentation');
    icon = registerOutput<String?>('icon');
    listingCount = registerOutput<int>('listingCount');
    location = registerOutput<String>('location');
    logLinkedDatasetQueryUserEmail = registerOutput<bool?>(
      'logLinkedDatasetQueryUserEmail',
    );
    this.name = registerOutput<String>('name');
    primaryContact = registerOutput<String?>('primaryContact');
    project = registerOutput<String>('project');
    sharingEnvironmentConfig =
        registerOutput<DataExchangeSharingEnvironmentConfig>(
          'sharingEnvironmentConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataExchangeSharingEnvironmentConfig.fromMap,
          ),
        );
  }

  /// Gets an existing [DataExchange] resource's state with the given [name] and [id].
  static DataExchange get(
    String name,
    pulumi.Input<String> id, {
    DataExchangeState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DataExchange._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DataExchange._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:bigqueryanalyticshub/dataExchange:DataExchange',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    dataExchangeId = registerOutput<String>('dataExchangeId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    discoveryType = registerOutput<String>('discoveryType');
    displayName = registerOutput<String>('displayName');
    documentation = registerOutput<String?>('documentation');
    icon = registerOutput<String?>('icon');
    listingCount = registerOutput<int>('listingCount');
    location = registerOutput<String>('location');
    logLinkedDatasetQueryUserEmail = registerOutput<bool?>(
      'logLinkedDatasetQueryUserEmail',
    );
    this.name = registerOutput<String>('name');
    primaryContact = registerOutput<String?>('primaryContact');
    project = registerOutput<String>('project');
    sharingEnvironmentConfig =
        registerOutput<DataExchangeSharingEnvironmentConfig>(
          'sharingEnvironmentConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataExchangeSharingEnvironmentConfig.fromMap,
          ),
        );
  }

  /// Creates a typed reference to an existing [DataExchange] resource.
  DataExchange.reference(String urn)
    : super(
        'gcp:bigqueryanalyticshub/dataExchange:DataExchange',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    dataExchangeId = registerOutput<String>('dataExchangeId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    discoveryType = registerOutput<String>('discoveryType');
    displayName = registerOutput<String>('displayName');
    documentation = registerOutput<String?>('documentation');
    icon = registerOutput<String?>('icon');
    listingCount = registerOutput<int>('listingCount');
    location = registerOutput<String>('location');
    logLinkedDatasetQueryUserEmail = registerOutput<bool?>(
      'logLinkedDatasetQueryUserEmail',
    );
    name = registerOutput<String>('name');
    primaryContact = registerOutput<String?>('primaryContact');
    project = registerOutput<String>('project');
    sharingEnvironmentConfig =
        registerOutput<DataExchangeSharingEnvironmentConfig>(
          'sharingEnvironmentConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataExchangeSharingEnvironmentConfig.fromMap,
          ),
        );
  }
}
