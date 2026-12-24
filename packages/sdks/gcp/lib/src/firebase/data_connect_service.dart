import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connect_service_args.dart';
import 'data_connect_service_state.dart';

/// A Firebase Data Connect service.
///
///
/// To get more information about Service, see:
///
/// * [API documentation](https://firebase.google.com/docs/reference/data-connect/rest)
/// * How-to Guides
/// * [Official Documentation](https://firebase.google.com/docs/data-connect)
///
///
/// ## Example Usage
///
/// ### Firebasedataconnect Service Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// // Enable Firebase Data Connect API
/// const fdc = new gcp.projects.Service("fdc", {
///     project: "my-project-name",
///     service: "firebasedataconnect.googleapis.com",
/// });
/// // Create a Firebase Data Connect service
/// const _default = new gcp.firebase.DataConnectService("default", {
///     project: "my-project-name",
///     location: "us-central1",
///     serviceId: "example-service",
///     deletionPolicy: "DEFAULT",
///     labels: {
///         label: "my-label",
///     },
///     annotations: {
///         key1: "value1",
///         key2: "value2",
///     },
/// }, {
///     dependsOn: [fdc],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// # Enable Firebase Data Connect API
/// fdc = gcp.projects.Service("fdc",
///     project="my-project-name",
///     service="firebasedataconnect.googleapis.com")
/// # Create a Firebase Data Connect service
/// default = gcp.firebase.DataConnectService("default",
///     project="my-project-name",
///     location="us-central1",
///     service_id="example-service",
///     deletion_policy="DEFAULT",
///     labels={
///         "label": "my-label",
///     },
///     annotations={
///         "key1": "value1",
///         "key2": "value2",
///     },
///     opts = pulumi.ResourceOptions(depends_on=[fdc]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     // Enable Firebase Data Connect API
///     var fdc = new Gcp.Projects.Service("fdc", new()
///     {
///         Project = "my-project-name",
///         ServiceName = "firebasedataconnect.googleapis.com",
///     });
///
///     // Create a Firebase Data Connect service
///     var @default = new Gcp.Firebase.DataConnectService("default", new()
///     {
///         Project = "my-project-name",
///         Location = "us-central1",
///         ServiceId = "example-service",
///         DeletionPolicy = "DEFAULT",
///         Labels =
///         {
///             { "label", "my-label" },
///         },
///         Annotations =
///         {
///             { "key1", "value1" },
///             { "key2", "value2" },
///         },
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             fdc,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/firebase"
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/projects"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		// Enable Firebase Data Connect API
/// 		fdc, err := projects.NewService(ctx, "fdc", &projects.ServiceArgs{
/// 			Project: pulumi.String("my-project-name"),
/// 			Service: pulumi.String("firebasedataconnect.googleapis.com"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Create a Firebase Data Connect service
/// 		_, err = firebase.NewDataConnectService(ctx, "default", &firebase.DataConnectServiceArgs{
/// 			Project:        pulumi.String("my-project-name"),
/// 			Location:       pulumi.String("us-central1"),
/// 			ServiceId:      pulumi.String("example-service"),
/// 			DeletionPolicy: pulumi.String("DEFAULT"),
/// 			Labels: pulumi.StringMap{
/// 				"label": pulumi.String("my-label"),
/// 			},
/// 			Annotations: pulumi.StringMap{
/// 				"key1": pulumi.String("value1"),
/// 				"key2": pulumi.String("value2"),
/// 			},
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			fdc,
/// 		}))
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
/// # Enable Firebase Data Connect API
/// resource "gcp_projects_service" "fdc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   project = "my-project-name"
///   service = "firebasedataconnect.googleapis.com"
/// }
/// # Create a Firebase Data Connect service
/// resource "gcp_firebase_data_connect_service" "default" {
///   depends_on = [gcp_projects_service.fdc]
///   lifecycle {
///     create_before_destroy = true
///   }
///   project         = "my-project-name"
///   location        = "us-central1"
///   service_id      = "example-service"
///   deletion_policy = "DEFAULT"
///   labels = {
///     "label" = "my-label"
///   }
///   annotations = {
///     "key1" = "value1"
///     "key2" = "value2"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.projects.Service;
/// import com.pulumi.gcp.projects.ServiceArgs;
/// import com.pulumi.gcp.firebase.DataConnectService;
/// import com.pulumi.gcp.firebase.DataConnectServiceArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         // Enable Firebase Data Connect API
///         var fdc = new Service("fdc", ServiceArgs.builder()
///             .project("my-project-name")
///             .service("firebasedataconnect.googleapis.com")
///             .build());
///
///         // Create a Firebase Data Connect service
///         var default_ = new DataConnectService("default", DataConnectServiceArgs.builder()
///             .project("my-project-name")
///             .location("us-central1")
///             .serviceId("example-service")
///             .deletionPolicy("DEFAULT")
///             .labels(Map.of("label", "my-label"))
///             .annotations(Map.ofEntries(
///                 Map.entry("key1", "value1"),
///                 Map.entry("key2", "value2")
///             ))
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(fdc)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   # Enable Firebase Data Connect API
///   fdc:
///     type: gcp:projects:Service
///     properties:
///       project: my-project-name
///       service: firebasedataconnect.googleapis.com
///   # Create a Firebase Data Connect service
///   default:
///     type: gcp:firebase:DataConnectService
///     properties:
///       project: my-project-name
///       location: us-central1
///       serviceId: example-service
///       deletionPolicy: DEFAULT
///       labels:
///         label: my-label
///       annotations:
///         key1: value1
///         key2: value2
///     options:
///       dependsOn:
///         - ${fdc}
/// ```
///
///
/// ### Firebasedataconnect Service With Force Deletion
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// // Enable Firebase Data Connect API
/// const fdc = new gcp.projects.Service("fdc", {
///     project: "my-project-name",
///     service: "firebasedataconnect.googleapis.com",
/// });
/// // Create a Firebase Data Connect service
/// const _default = new gcp.firebase.DataConnectService("default", {
///     project: "my-project-name",
///     location: "us-central1",
///     serviceId: "example-service",
///     deletionPolicy: "FORCE",
/// }, {
///     dependsOn: [fdc],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// # Enable Firebase Data Connect API
/// fdc = gcp.projects.Service("fdc",
///     project="my-project-name",
///     service="firebasedataconnect.googleapis.com")
/// # Create a Firebase Data Connect service
/// default = gcp.firebase.DataConnectService("default",
///     project="my-project-name",
///     location="us-central1",
///     service_id="example-service",
///     deletion_policy="FORCE",
///     opts = pulumi.ResourceOptions(depends_on=[fdc]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     // Enable Firebase Data Connect API
///     var fdc = new Gcp.Projects.Service("fdc", new()
///     {
///         Project = "my-project-name",
///         ServiceName = "firebasedataconnect.googleapis.com",
///     });
///
///     // Create a Firebase Data Connect service
///     var @default = new Gcp.Firebase.DataConnectService("default", new()
///     {
///         Project = "my-project-name",
///         Location = "us-central1",
///         ServiceId = "example-service",
///         DeletionPolicy = "FORCE",
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             fdc,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/firebase"
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/projects"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		// Enable Firebase Data Connect API
/// 		fdc, err := projects.NewService(ctx, "fdc", &projects.ServiceArgs{
/// 			Project: pulumi.String("my-project-name"),
/// 			Service: pulumi.String("firebasedataconnect.googleapis.com"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		// Create a Firebase Data Connect service
/// 		_, err = firebase.NewDataConnectService(ctx, "default", &firebase.DataConnectServiceArgs{
/// 			Project:        pulumi.String("my-project-name"),
/// 			Location:       pulumi.String("us-central1"),
/// 			ServiceId:      pulumi.String("example-service"),
/// 			DeletionPolicy: pulumi.String("FORCE"),
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			fdc,
/// 		}))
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
/// # Enable Firebase Data Connect API
/// resource "gcp_projects_service" "fdc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   project = "my-project-name"
///   service = "firebasedataconnect.googleapis.com"
/// }
/// # Create a Firebase Data Connect service
/// resource "gcp_firebase_data_connect_service" "default" {
///   depends_on = [gcp_projects_service.fdc]
///   lifecycle {
///     create_before_destroy = true
///   }
///   project         = "my-project-name"
///   location        = "us-central1"
///   service_id      = "example-service"
///   deletion_policy = "FORCE"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.projects.Service;
/// import com.pulumi.gcp.projects.ServiceArgs;
/// import com.pulumi.gcp.firebase.DataConnectService;
/// import com.pulumi.gcp.firebase.DataConnectServiceArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         // Enable Firebase Data Connect API
///         var fdc = new Service("fdc", ServiceArgs.builder()
///             .project("my-project-name")
///             .service("firebasedataconnect.googleapis.com")
///             .build());
///
///         // Create a Firebase Data Connect service
///         var default_ = new DataConnectService("default", DataConnectServiceArgs.builder()
///             .project("my-project-name")
///             .location("us-central1")
///             .serviceId("example-service")
///             .deletionPolicy("FORCE")
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(fdc)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   # Enable Firebase Data Connect API
///   fdc:
///     type: gcp:projects:Service
///     properties:
///       project: my-project-name
///       service: firebasedataconnect.googleapis.com
///   # Create a Firebase Data Connect service
///   default:
///     type: gcp:firebase:DataConnectService
///     properties:
///       project: my-project-name
///       location: us-central1
///       serviceId: example-service
///       deletionPolicy: FORCE
///     options:
///       dependsOn:
///         - ${fdc}
/// ```
///
///
/// ## Import
///
/// Service can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/services/{{service_id}}`
/// * `{{project}}/{{location}}/{{service_id}}`
/// * `{{location}}/{{service_id}}`
///
///
/// When using the `pulumi import` command, Service can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:firebase/dataConnectService:DataConnectService default projects/{{project}}/locations/{{location}}/services/{{service_id}}
/// $ pulumi import gcp:firebase/dataConnectService:DataConnectService default {{project}}/{{location}}/{{service_id}}
/// $ pulumi import gcp:firebase/dataConnectService:DataConnectService default {{location}}/{{service_id}}
/// ```
class DataConnectService extends pulumi.CustomResource {
  /// Optional. Stores small amounts of arbitrary data.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  late final pulumi.Output<Map<String, String>?> annotations;

  /// Output only. [Output only] Create time stamp.
  late final pulumi.Output<String> createTime;

  /// The deletion policy for the database. Setting the field to FORCE allows the
  /// Service to be deleted even if a Schema or Connector is present. By default,
  /// the Service deletion will only succeed when no Schema or Connectors are
  /// present.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", the command will behave as if set to "DEFAULT".
  ///
  /// Possible values: DEFAULT, FORCE, PREVENT, ABANDON, DELETE
  late final pulumi.Output<String> deletionPolicy;

  /// Optional. Mutable human-readable name. 63 character limit.
  late final pulumi.Output<String?> displayName;

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveAnnotations;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// Output only. This checksum is computed by the server based on the value of other
  /// fields, and may be sent on update and delete requests to ensure the
  /// client has an up-to-date value before proceeding.
  /// [AIP-154](https://google.aip.dev/154)
  late final pulumi.Output<String> etag;

  /// Optional. Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// The region in which the service resides, e.g. "us-central1" or "asia-east1".
  late final pulumi.Output<String> location;

  /// Identifier. The relative resource name of the Firebase Data Connect service, in the
  /// format:
  /// ```
  /// projects/{project}/locations/{location}/services/{service}
  /// ```
  /// Note that the service ID is specific to Firebase Data Connect and does not
  /// correspond to any of the instance IDs of the underlying data source
  /// connections.
  late final pulumi.Output<String> name;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Output only. A field that if true, indicates that the system is working update the
  /// service.
  late final pulumi.Output<bool> reconciling;

  /// Required. The ID to use for the service, which will become the final component of the
  /// service's resource name.
  late final pulumi.Output<String> serviceId;

  /// Output only. System-assigned, unique identifier.
  late final pulumi.Output<String> uid;

  /// Output only. [Output only] Update time stamp.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [DataConnectService].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DataConnectService]. {@macro pulumi_firebase_data_connect_service_data_connect_service_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DataConnectService(
    String name, {
    DataConnectServiceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:firebase/dataConnectService:DataConnectService',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
         additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
       ) {
    annotations = registerOutput<Map<String, String>?>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String?>('displayName');
    effectiveAnnotations = registerOutput<Map<String, String>>(
      'effectiveAnnotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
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
    reconciling = registerOutput<bool>('reconciling');
    serviceId = registerOutput<String>('serviceId');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Gets an existing [DataConnectService] resource's state with the given [name] and [id].
  static DataConnectService get(
    String name,
    pulumi.Input<String> id, {
    DataConnectServiceState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DataConnectService._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DataConnectService._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:firebase/dataConnectService:DataConnectService',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    annotations = registerOutput<Map<String, String>?>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String?>('displayName');
    effectiveAnnotations = registerOutput<Map<String, String>>(
      'effectiveAnnotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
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
    reconciling = registerOutput<bool>('reconciling');
    serviceId = registerOutput<String>('serviceId');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [DataConnectService] resource.
  DataConnectService.reference(String urn)
    : super(
        'gcp:firebase/dataConnectService:DataConnectService',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
        isResourceReference: true,
      ) {
    annotations = registerOutput<Map<String, String>?>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String?>('displayName');
    effectiveAnnotations = registerOutput<Map<String, String>>(
      'effectiveAnnotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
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
    reconciling = registerOutput<bool>('reconciling');
    serviceId = registerOutput<String>('serviceId');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }
}
