// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_blueprint.dart';
import 'release_input_variable_default.dart';
import 'release_release_requirements.dart';

/// {@template pulumi_saasruntime_release_release_args_doc}
/// The set of arguments for Release.
/// {@endtemplate}
/// {@macro pulumi_saasruntime_release_release_args_doc}
class const ReleaseArgs({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Blueprints are OCI Images that contain all of the artifacts needed to
  /// provision a unit. Metadata such as, type of the engine used to actuate the
  /// blueprint (e.g. terraform, helm etc) and version will come from the image
  /// manifest. If the hostname is omitted, it will be assumed to be the regional
  /// path to Artifact Registry (eg. us-east1-docker.pkg.dev).
  /// Structure is documented below.
  final pulumi.Input<ReleaseBlueprint?>? blueprint,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Mapping of input variables to default values. Maximum 100
  /// Structure is documented below.
  final pulumi.Input<List<ReleaseInputVariableDefault>?>? inputVariableDefaults,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID value for the new release.
  required final pulumi.Input<String> releaseId,

  /// Set of requirements to be fulfilled on the Unit when using this Release.
  /// Structure is documented below.
  final pulumi.Input<ReleaseReleaseRequirements?>? releaseRequirements,

  /// Reference to the UnitKind this Release corresponds to (required and
  /// immutable once created).
  required final pulumi.Input<String> unitKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'blueprint':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseBlueprint,
            Map<String, dynamic>
          >(blueprint, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'inputVariableDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReleaseInputVariableDefault>,
            List<Map<String, dynamic>>
          >(
            inputVariableDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  ReleaseInputVariableDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'releaseId': releaseId,
      'releaseRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseReleaseRequirements,
            Map<String, dynamic>
          >(releaseRequirements, (value) => value.toMap()),
      'unitKind': unitKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      blueprint: pulumi.decodeOptionalObjectInput(
        map['blueprint'],
        ReleaseBlueprint.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      inputVariableDefaults: pulumi.decodeOptionalInput(
        map['inputVariableDefaults'],
        (value) =>
            pulumi.decodeObjectList(value, ReleaseInputVariableDefault.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseId: pulumi.decodeInput(map['releaseId'], pulumi.decodeString),
      releaseRequirements: pulumi.decodeOptionalObjectInput(
        map['releaseRequirements'],
        ReleaseReleaseRequirements.fromMap,
      ),
      unitKind: pulumi.decodeInput(map['unitKind'], pulumi.decodeString),
    );
  }
}
