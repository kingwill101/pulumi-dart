// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_cluster_authorization.dart';
import 'azure_cluster_azure_services_authentication.dart';
import 'azure_cluster_control_plane.dart';
import 'azure_cluster_fleet.dart';
import 'azure_cluster_logging_config.dart';
import 'azure_cluster_networking.dart';

/// {@template pulumi_container_azure_cluster_azure_cluster_args_doc}
/// The set of arguments for AzureCluster.
/// {@endtemplate}
/// {@macro pulumi_container_azure_cluster_azure_cluster_args_doc}
class const AzureClusterArgs({
  /// Optional. Annotations on the cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Keys can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Configuration related to the cluster RBAC settings.
  required final pulumi.Input<AzureClusterAuthorization> authorization,

  /// The Azure region where the cluster runs. Each Google Cloud region supports a subset of nearby Azure regions. You can call to list all supported Azure regions within a given Google Cloud region.
  required final pulumi.Input<String> azureRegion,

  /// Azure authentication configuration for management of Azure resources
  final pulumi.Input<AzureClusterAzureServicesAuthentication?>?
  azureServicesAuthentication,

  /// Name of the AzureClient. The `AzureClient` resource must reside on the same GCP project and region as the `AzureCluster`. `AzureClient` names are formatted as `projects/&lt;project-number&gt;/locations/&lt;region&gt;/azureClients/&lt;client-id&gt;`. See Resource Names (https:cloud.google.com/apis/design/resource_names) for more details on Google Cloud resource names.
  final pulumi.Input<String?>? client,

  /// Configuration related to the cluster control plane.
  required final pulumi.Input<AzureClusterControlPlane> controlPlane,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. A human readable description of this cluster. Cannot be longer than 255 UTF-8 encoded bytes.
  final pulumi.Input<String?>? description,

  /// Fleet configuration.
  required final pulumi.Input<AzureClusterFleet> fleet,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// Logging configuration.
  final pulumi.Input<AzureClusterLoggingConfig?>? loggingConfig,

  /// The name of this resource.
  final pulumi.Input<String?>? name,

  /// Cluster-wide networking configuration.
  required final pulumi.Input<AzureClusterNetworking> networking,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// The ARM ID of the resource group where the cluster resources are deployed. For example: `/subscriptions/*/resourceGroups/*`
  required final pulumi.Input<String> resourceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authorization':
          pulumi.Input.mapInputValue<
            AzureClusterAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'azureRegion': azureRegion,
      'azureServicesAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            AzureClusterAzureServicesAuthentication,
            Map<String, dynamic>
          >(azureServicesAuthentication, (value) => value.toMap()),
      'client': ?client,
      'controlPlane':
          pulumi.Input.mapInputValue<
            AzureClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fleet':
          pulumi.Input.mapInputValue<AzureClusterFleet, Map<String, dynamic>>(
            fleet,
            (value) => value.toMap(),
          ),
      'location': location,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AzureClusterLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'name': ?name,
      'networking':
          pulumi.Input.mapInputValue<
            AzureClusterNetworking,
            Map<String, dynamic>
          >(networking, (value) => value.toMap()),
      'project': ?project,
      'resourceGroupId': resourceGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorization: pulumi.decodeObjectInput(
        map['authorization'],
        AzureClusterAuthorization.fromMap,
      ),
      azureRegion: pulumi.decodeInput(map['azureRegion'], pulumi.decodeString),
      azureServicesAuthentication: pulumi.decodeOptionalObjectInput(
        map['azureServicesAuthentication'],
        AzureClusterAzureServicesAuthentication.fromMap,
      ),
      client: pulumi.decodeOptionalInput(map['client'], pulumi.decodeString),
      controlPlane: pulumi.decodeObjectInput(
        map['controlPlane'],
        AzureClusterControlPlane.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fleet: pulumi.decodeObjectInput(map['fleet'], AzureClusterFleet.fromMap),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        AzureClusterLoggingConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeObjectInput(
        map['networking'],
        AzureClusterNetworking.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
