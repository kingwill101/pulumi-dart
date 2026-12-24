import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_args.dart';
import 'workstation_state.dart';

/// A single instance of a developer workstation with its own persistent storage.
///
///
/// To get more information about Workstation, see:
///
/// * [API documentation](https://cloud.google.com/workstations/docs/reference/rest/v1/projects.locations.workstationClusters.workstationConfigs.workstations)
/// * How-to Guides
/// * [Workstations](https://cloud.google.com/workstations/docs/)
///
///
/// ## Example Usage
///
/// ### Workstation Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const _default = new gcp.compute.Network("default", {
///     name: "workstation-cluster",
///     autoCreateSubnetworks: false,
/// });
/// const defaultSubnetwork = new gcp.compute.Subnetwork("default", {
///     name: "workstation-cluster",
///     ipCidrRange: "10.0.0.0/24",
///     region: "us-east4",
///     network: _default.name,
/// });
/// const defaultWorkstationCluster = new gcp.workstations.WorkstationCluster("default", {
///     workstationClusterId: "workstation-cluster",
///     network: _default.id,
///     subnetwork: defaultSubnetwork.id,
///     location: "us-east4",
///     labels: {
///         label: "key",
///     },
///     annotations: {
///         "label-one": "value-one",
///     },
/// });
/// const defaultWorkstationConfig = new gcp.workstations.WorkstationConfig("default", {
///     workstationConfigId: "workstation-config",
///     workstationClusterId: defaultWorkstationCluster.workstationClusterId,
///     location: "us-east4",
///     host: {
///         gceInstance: {
///             machineType: "e2-standard-4",
///             bootDiskSizeGb: 35,
///             disablePublicIpAddresses: true,
///         },
///     },
/// });
/// const defaultWorkstation = new gcp.workstations.Workstation("default", {
///     workstationId: "work-station",
///     workstationConfigId: defaultWorkstationConfig.workstationConfigId,
///     workstationClusterId: defaultWorkstationCluster.workstationClusterId,
///     location: "us-east4",
///     labels: {
///         label: "key",
///     },
///     env: {
///         name: "foo",
///     },
///     annotations: {
///         "label-one": "value-one",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// default = gcp.compute.Network("default",
///     name="workstation-cluster",
///     auto_create_subnetworks=False)
/// default_subnetwork = gcp.compute.Subnetwork("default",
///     name="workstation-cluster",
///     ip_cidr_range="10.0.0.0/24",
///     region="us-east4",
///     network=default.name)
/// default_workstation_cluster = gcp.workstations.WorkstationCluster("default",
///     workstation_cluster_id="workstation-cluster",
///     network=default.id,
///     subnetwork=default_subnetwork.id,
///     location="us-east4",
///     labels={
///         "label": "key",
///     },
///     annotations={
///         "label-one": "value-one",
///     })
/// default_workstation_config = gcp.workstations.WorkstationConfig("default",
///     workstation_config_id="workstation-config",
///     workstation_cluster_id=default_workstation_cluster.workstation_cluster_id,
///     location="us-east4",
///     host={
///         "gce_instance": {
///             "machine_type": "e2-standard-4",
///             "boot_disk_size_gb": 35,
///             "disable_public_ip_addresses": True,
///         },
///     })
/// default_workstation = gcp.workstations.Workstation("default",
///     workstation_id="work-station",
///     workstation_config_id=default_workstation_config.workstation_config_id,
///     workstation_cluster_id=default_workstation_cluster.workstation_cluster_id,
///     location="us-east4",
///     labels={
///         "label": "key",
///     },
///     env={
///         "name": "foo",
///     },
///     annotations={
///         "label-one": "value-one",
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
///     var @default = new Gcp.Compute.Network("default", new()
///     {
///         Name = "workstation-cluster",
///         AutoCreateSubnetworks = false,
///     });
///
///     var defaultSubnetwork = new Gcp.Compute.Subnetwork("default", new()
///     {
///         Name = "workstation-cluster",
///         IpCidrRange = "10.0.0.0/24",
///         Region = "us-east4",
///         Network = @default.Name,
///     });
///
///     var defaultWorkstationCluster = new Gcp.Workstations.WorkstationCluster("default", new()
///     {
///         WorkstationClusterId = "workstation-cluster",
///         Network = @default.Id,
///         Subnetwork = defaultSubnetwork.Id,
///         Location = "us-east4",
///         Labels =
///         {
///             { "label", "key" },
///         },
///         Annotations =
///         {
///             { "label-one", "value-one" },
///         },
///     });
///
///     var defaultWorkstationConfig = new Gcp.Workstations.WorkstationConfig("default", new()
///     {
///         WorkstationConfigId = "workstation-config",
///         WorkstationClusterId = defaultWorkstationCluster.WorkstationClusterId,
///         Location = "us-east4",
///         Host = new Gcp.Workstations.Inputs.WorkstationConfigHostArgs
///         {
///             GceInstance = new Gcp.Workstations.Inputs.WorkstationConfigHostGceInstanceArgs
///             {
///                 MachineType = "e2-standard-4",
///                 BootDiskSizeGb = 35,
///                 DisablePublicIpAddresses = true,
///             },
///         },
///     });
///
///     var defaultWorkstation = new Gcp.Workstations.Workstation("default", new()
///     {
///         WorkstationId = "work-station",
///         WorkstationConfigId = defaultWorkstationConfig.WorkstationConfigId,
///         WorkstationClusterId = defaultWorkstationCluster.WorkstationClusterId,
///         Location = "us-east4",
///         Labels =
///         {
///             { "label", "key" },
///         },
///         Env =
///         {
///             { "name", "foo" },
///         },
///         Annotations =
///         {
///             { "label-one", "value-one" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/compute"
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/workstations"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_default, err := compute.NewNetwork(ctx, "default", &compute.NetworkArgs{
/// 			Name:                  pulumi.String("workstation-cluster"),
/// 			AutoCreateSubnetworks: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		defaultSubnetwork, err := compute.NewSubnetwork(ctx, "default", &compute.SubnetworkArgs{
/// 			Name:        pulumi.String("workstation-cluster"),
/// 			IpCidrRange: pulumi.String("10.0.0.0/24"),
/// 			Region:      pulumi.String("us-east4"),
/// 			Network:     _default.Name,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		defaultWorkstationCluster, err := workstations.NewWorkstationCluster(ctx, "default", &workstations.WorkstationClusterArgs{
/// 			WorkstationClusterId: pulumi.String("workstation-cluster"),
/// 			Network:              _default.ID(),
/// 			Subnetwork:           defaultSubnetwork.ID(),
/// 			Location:             pulumi.String("us-east4"),
/// 			Labels: pulumi.StringMap{
/// 				"label": pulumi.String("key"),
/// 			},
/// 			Annotations: pulumi.StringMap{
/// 				"label-one": pulumi.String("value-one"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		defaultWorkstationConfig, err := workstations.NewWorkstationConfig(ctx, "default", &workstations.WorkstationConfigArgs{
/// 			WorkstationConfigId:  pulumi.String("workstation-config"),
/// 			WorkstationClusterId: defaultWorkstationCluster.WorkstationClusterId,
/// 			Location:             pulumi.String("us-east4"),
/// 			Host: &workstations.WorkstationConfigHostArgs{
/// 				GceInstance: &workstations.WorkstationConfigHostGceInstanceArgs{
/// 					MachineType:              pulumi.String("e2-standard-4"),
/// 					BootDiskSizeGb:           pulumi.Int(35),
/// 					DisablePublicIpAddresses: pulumi.Bool(true),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = workstations.NewWorkstation(ctx, "default", &workstations.WorkstationArgs{
/// 			WorkstationId:        pulumi.String("work-station"),
/// 			WorkstationConfigId:  defaultWorkstationConfig.WorkstationConfigId,
/// 			WorkstationClusterId: defaultWorkstationCluster.WorkstationClusterId,
/// 			Location:             pulumi.String("us-east4"),
/// 			Labels: pulumi.StringMap{
/// 				"label": pulumi.String("key"),
/// 			},
/// 			Env: pulumi.StringMap{
/// 				"name": pulumi.String("foo"),
/// 			},
/// 			Annotations: pulumi.StringMap{
/// 				"label-one": pulumi.String("value-one"),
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
/// resource "gcp_compute_network" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                    = "workstation-cluster"
///   auto_create_subnetworks = false
/// }
/// resource "gcp_compute_subnetwork" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name          = "workstation-cluster"
///   ip_cidr_range = "10.0.0.0/24"
///   region        = "us-east4"
///   network       = gcp_compute_network.default.name
/// }
/// resource "gcp_workstations_workstation_cluster" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   workstation_cluster_id = "workstation-cluster"
///   network                = gcp_compute_network.default.id
///   subnetwork             = gcp_compute_subnetwork.default.id
///   location               = "us-east4"
///   labels = {
///     "label" = "key"
///   }
///   annotations = {
///     "label-one" = "value-one"
///   }
/// }
/// resource "gcp_workstations_workstation_config" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   workstation_config_id  = "workstation-config"
///   workstation_cluster_id = gcp_workstations_workstation_cluster.default.workstation_cluster_id
///   location               = "us-east4"
///   host = {
///     gce_instance = {
///       machine_type                = "e2-standard-4"
///       boot_disk_size_gb           = 35
///       disable_public_ip_addresses = true
///     }
///   }
/// }
/// resource "gcp_workstations_workstation" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   workstation_id         = "work-station"
///   workstation_config_id  = gcp_workstations_workstation_config.default.workstation_config_id
///   workstation_cluster_id = gcp_workstations_workstation_cluster.default.workstation_cluster_id
///   location               = "us-east4"
///   labels = {
///     "label" = "key"
///   }
///   env = {
///     "name" = "foo"
///   }
///   annotations = {
///     "label-one" = "value-one"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.compute.Network;
/// import com.pulumi.gcp.compute.NetworkArgs;
/// import com.pulumi.gcp.compute.Subnetwork;
/// import com.pulumi.gcp.compute.SubnetworkArgs;
/// import com.pulumi.gcp.workstations.WorkstationCluster;
/// import com.pulumi.gcp.workstations.WorkstationClusterArgs;
/// import com.pulumi.gcp.workstations.WorkstationConfig;
/// import com.pulumi.gcp.workstations.WorkstationConfigArgs;
/// import com.pulumi.gcp.workstations.inputs.WorkstationConfigHostArgs;
/// import com.pulumi.gcp.workstations.inputs.WorkstationConfigHostGceInstanceArgs;
/// import com.pulumi.gcp.workstations.Workstation;
/// import com.pulumi.gcp.workstations.WorkstationArgs;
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
///         var default_ = new Network("default", NetworkArgs.builder()
///             .name("workstation-cluster")
///             .autoCreateSubnetworks(false)
///             .build());
///
///         var defaultSubnetwork = new Subnetwork("defaultSubnetwork", SubnetworkArgs.builder()
///             .name("workstation-cluster")
///             .ipCidrRange("10.0.0.0/24")
///             .region("us-east4")
///             .network(default_.name())
///             .build());
///
///         var defaultWorkstationCluster = new WorkstationCluster("defaultWorkstationCluster", WorkstationClusterArgs.builder()
///             .workstationClusterId("workstation-cluster")
///             .network(default_.id())
///             .subnetwork(defaultSubnetwork.id())
///             .location("us-east4")
///             .labels(Map.of("label", "key"))
///             .annotations(Map.of("label-one", "value-one"))
///             .build());
///
///         var defaultWorkstationConfig = new WorkstationConfig("defaultWorkstationConfig", WorkstationConfigArgs.builder()
///             .workstationConfigId("workstation-config")
///             .workstationClusterId(defaultWorkstationCluster.workstationClusterId())
///             .location("us-east4")
///             .host(WorkstationConfigHostArgs.builder()
///                 .gceInstance(WorkstationConfigHostGceInstanceArgs.builder()
///                     .machineType("e2-standard-4")
///                     .bootDiskSizeGb(35)
///                     .disablePublicIpAddresses(true)
///                     .build())
///                 .build())
///             .build());
///
///         var defaultWorkstation = new Workstation("defaultWorkstation", WorkstationArgs.builder()
///             .workstationId("work-station")
///             .workstationConfigId(defaultWorkstationConfig.workstationConfigId())
///             .workstationClusterId(defaultWorkstationCluster.workstationClusterId())
///             .location("us-east4")
///             .labels(Map.of("label", "key"))
///             .env(Map.of("name", "foo"))
///             .annotations(Map.of("label-one", "value-one"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   default:
///     type: gcp:compute:Network
///     properties:
///       name: workstation-cluster
///       autoCreateSubnetworks: false
///   defaultSubnetwork:
///     type: gcp:compute:Subnetwork
///     name: default
///     properties:
///       name: workstation-cluster
///       ipCidrRange: 10.0.0.0/24
///       region: us-east4
///       network: ${default.name}
///   defaultWorkstationCluster:
///     type: gcp:workstations:WorkstationCluster
///     name: default
///     properties:
///       workstationClusterId: workstation-cluster
///       network: ${default.id}
///       subnetwork: ${defaultSubnetwork.id}
///       location: us-east4
///       labels:
///         label: key
///       annotations:
///         label-one: value-one
///   defaultWorkstationConfig:
///     type: gcp:workstations:WorkstationConfig
///     name: default
///     properties:
///       workstationConfigId: workstation-config
///       workstationClusterId: ${defaultWorkstationCluster.workstationClusterId}
///       location: us-east4
///       host:
///         gceInstance:
///           machineType: e2-standard-4
///           bootDiskSizeGb: 35
///           disablePublicIpAddresses: true
///   defaultWorkstation:
///     type: gcp:workstations:Workstation
///     name: default
///     properties:
///       workstationId: work-station
///       workstationConfigId: ${defaultWorkstationConfig.workstationConfigId}
///       workstationClusterId: ${defaultWorkstationCluster.workstationClusterId}
///       location: us-east4
///       labels:
///         label: key
///       env:
///         name: foo
///       annotations:
///         label-one: value-one
/// ```
///
///
/// ## Regional Endpoint Policies
///
/// This resource supports Regional Endpoint Policies (REP). See the provider reference for more details on configuration.
///
/// ## Import
///
/// Workstation can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/locations/{{location}}/workstationClusters/{{workstation_cluster_id}}/workstationConfigs/{{workstation_config_id}}/workstations/{{workstation_id}}`
/// * `{{project}}/{{location}}/{{workstation_cluster_id}}/{{workstation_config_id}}/{{workstation_id}}`
/// * `{{location}}/{{workstation_cluster_id}}/{{workstation_config_id}}/{{workstation_id}}`
///
///
/// When using the `pulumi import` command, Workstation can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:workstations/workstation:Workstation default projects/{{project}}/locations/{{location}}/workstationClusters/{{workstation_cluster_id}}/workstationConfigs/{{workstation_config_id}}/workstations/{{workstation_id}}
/// $ pulumi import gcp:workstations/workstation:Workstation default {{project}}/{{location}}/{{workstation_cluster_id}}/{{workstation_config_id}}/{{workstation_id}}
/// $ pulumi import gcp:workstations/workstation:Workstation default {{location}}/{{workstation_cluster_id}}/{{workstation_config_id}}/{{workstation_id}}
/// ```
class Workstation extends pulumi.CustomResource {
  /// Client-specified annotations. This is distinct from labels.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  late final pulumi.Output<Map<String, String>?> annotations;

  /// Time when this resource was created.
  late final pulumi.Output<String> createTime;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// Human-readable name for this resource.
  late final pulumi.Output<String?> displayName;

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveAnnotations;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// 'Client-specified environment variables passed to the workstation container's entrypoint.'
  late final pulumi.Output<Map<String, String>?> env;

  /// Host to which clients can send HTTPS traffic that will be received by the workstation.
  /// Authorized traffic will be received to the workstation as HTTP on port 80.
  /// To send traffic to a different port, clients may prefix the host with the destination port in the format "{port}-{host}".
  late final pulumi.Output<String> host;

  /// Client-specified labels that are applied to the resource and that are also propagated to the underlying Compute Engine resources.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// The location where the workstation parent resources reside.
  late final pulumi.Output<String> location;

  /// Full name of this resource.
  late final pulumi.Output<String> name;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Full resource name of the source workstation from which the workstation's persistent
  /// directories will be cloned from during creation.
  late final pulumi.Output<String?> sourceWorkstation;

  /// Current state of the workstation.
  late final pulumi.Output<String> state;

  /// A system-assigned unique identified for this resource.
  late final pulumi.Output<String> uid;

  /// The ID of the parent workstation cluster.
  late final pulumi.Output<String> workstationClusterId;

  /// The ID of the parent workstation cluster config.
  late final pulumi.Output<String> workstationConfigId;

  /// ID to use for the workstation.
  late final pulumi.Output<String> workstationId;

  /// Creates a new [Workstation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Workstation]. {@macro pulumi_workstations_workstation_workstation_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Workstation(
    String name, {
    WorkstationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:workstations/workstation:Workstation',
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
    env = registerOutput<Map<String, String>?>(
      'env',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    host = registerOutput<String>('host');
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
    sourceWorkstation = registerOutput<String?>('sourceWorkstation');
    state = registerOutput<String>('state');
    uid = registerOutput<String>('uid');
    workstationClusterId = registerOutput<String>('workstationClusterId');
    workstationConfigId = registerOutput<String>('workstationConfigId');
    workstationId = registerOutput<String>('workstationId');
  }

  /// Gets an existing [Workstation] resource's state with the given [name] and [id].
  static Workstation get(
    String name,
    pulumi.Input<String> id, {
    WorkstationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Workstation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Workstation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:workstations/workstation:Workstation',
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
    env = registerOutput<Map<String, String>?>(
      'env',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    host = registerOutput<String>('host');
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
    sourceWorkstation = registerOutput<String?>('sourceWorkstation');
    this.state = registerOutput<String>('state');
    uid = registerOutput<String>('uid');
    workstationClusterId = registerOutput<String>('workstationClusterId');
    workstationConfigId = registerOutput<String>('workstationConfigId');
    workstationId = registerOutput<String>('workstationId');
  }

  /// Creates a typed reference to an existing [Workstation] resource.
  Workstation.reference(String urn)
    : super(
        'gcp:workstations/workstation:Workstation',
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
    env = registerOutput<Map<String, String>?>(
      'env',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    host = registerOutput<String>('host');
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
    sourceWorkstation = registerOutput<String?>('sourceWorkstation');
    state = registerOutput<String>('state');
    uid = registerOutput<String>('uid');
    workstationClusterId = registerOutput<String>('workstationClusterId');
    workstationConfigId = registerOutput<String>('workstationConfigId');
    workstationId = registerOutput<String>('workstationId');
  }
}
