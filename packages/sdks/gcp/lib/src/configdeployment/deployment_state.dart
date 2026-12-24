// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_terraform_blueprint.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Optional. Arbitrary key-value metadata storage.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Location for Cloud Build logs and artifacts.
  final pulumi.Input<String?>? artifactsGcsBucket,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// If true, deletes the deployment and its nested resources.
  final pulumi.Input<bool?>? forceDestroy,

  /// If true, attempts to automatically import resources on 409 conflict.
  final pulumi.Input<bool?>? importExistingResources,

  /// Optional. User-defined metadata for the deployment.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Output only. Revision name most recently applied.
  final pulumi.Input<String?>? latestRevision,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// The user-specified ID of the deployment.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Controls quota checks.
  /// Possible values are: `ENABLED`, `ENFORCED`.
  final pulumi.Input<String?>? quotaValidation,

  /// Required. User-specified Service Account (SA) credentials to be used when actuating resources.
  final pulumi.Input<String?>? serviceAccount,

  /// Output only. Current state of the deployment.
  final pulumi.Input<String?>? state,

  /// A bundle of HCL files in a GCS bucket or Git repo.
  /// Structure is documented below.
  final pulumi.Input<DeploymentTerraformBlueprint?>? terraformBlueprint,

  /// Optional constraint on the Terraform version.
  final pulumi.Input<String?>? tfVersionConstraint,

  /// Custom Cloud Build worker pool resource name.
  final pulumi.Input<String?>? workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'artifactsGcsBucket': ?artifactsGcsBucket,
      'deletionPolicy': ?deletionPolicy,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'forceDestroy': ?forceDestroy,
      'importExistingResources': ?importExistingResources,
      'labels': ?labels,
      'latestRevision': ?latestRevision,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'quotaValidation': ?quotaValidation,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
      'terraformBlueprint':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTerraformBlueprint,
            Map<String, dynamic>
          >(terraformBlueprint, (value) => value.toMap()),
      'tfVersionConstraint': ?tfVersionConstraint,
      'workerPool': ?workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      artifactsGcsBucket: pulumi.decodeOptionalInput(
        map['artifactsGcsBucket'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      importExistingResources: pulumi.decodeOptionalInput(
        map['importExistingResources'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      quotaValidation: pulumi.decodeOptionalInput(
        map['quotaValidation'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      terraformBlueprint: pulumi.decodeOptionalObjectInput(
        map['terraformBlueprint'],
        DeploymentTerraformBlueprint.fromMap,
      ),
      tfVersionConstraint: pulumi.decodeOptionalInput(
        map['tfVersionConstraint'],
        pulumi.decodeString,
      ),
      workerPool: pulumi.decodeOptionalInput(
        map['workerPool'],
        pulumi.decodeString,
      ),
    );
  }
}
