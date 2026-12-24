// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saa_sapplication_template.dart';
import 'saa_scondition.dart';
import 'saa_serror.dart';
import 'saa_slocation.dart';

/// Input properties used for looking up and filtering SaaS resources.
class const SaaSState({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Reference to a composite Application Design Center ApplicationTemplate.
  /// When `revision` is set, the service imports the template components into
  /// equivalent UnitKind, Release and Blueprint resources. Create waits for
  /// the import to finish. Update waits when the template changes or when the
  /// Saas was failed, running, or not yet started. Both fail if `state`
  /// becomes `STATE_FAILED`.
  /// * The import creates UnitKinds (named `u-&lt;rootModuleId&gt;-&lt;6 chars&gt;`) and
  /// their Releases, and copies the Saas, the UnitKinds and the Releases to
  /// `global` and to the other `locations`. Terraform doesn't manage or
  /// delete any of them, including when this field changes. Before
  /// destroying or replacing the Saas (including `pulumi up -replace`
  /// and recreating a tainted Saas), delete the imported UnitKinds and
  /// Releases in every location: the API rejects the deletion of a Saas
  /// that still has UnitKinds.
  /// * After a failed import, fix the template and change `revision`. Any
  /// apply that changes a failed Saas restarts the import, and the provider
  /// waits for the restarted import to finish or fail again.
  /// * While an import is running, the provider retries template or revision
  /// updates and DELETE until it finishes, within the resource timeouts.
  /// * Don't create Terraform-managed UnitKinds whose
  /// `applicationTemplateComponent` matches a component of this
  /// template: the import adopts them and overwrites their fields.
  /// * Set this field only on the source-region Saas, not on the copies in
  /// `global` or other `locations`.
  /// Structure is documented below.
  final pulumi.Input<SaaSApplicationTemplate?>? applicationTemplate,

  /// Name of the repository in Artifact Registry for system-generated
  /// Blueprints, for example the Blueprints of imported ApplicationTemplates.
  final pulumi.Input<String?>? blueprintRepo,

  /// A set of conditions which indicate the various conditions this resource can
  /// have.
  /// Structure is documented below.
  final pulumi.Input<List<SaaSCondition>?>? conditions,

  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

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

  /// If the state is `STATE_FAILED`, the corresponding error code and message.
  /// Structure is documented below.
  final pulumi.Input<List<SaaSError>?>? errors,

  /// An opaque value that uniquely identifies a version or
  /// generation of a resource. It can be used to confirm that the client
  /// and server agree on the ordering of a resource being written.
  final pulumi.Input<String?>? etag,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// List of locations that the service is available in. Rollout refers to the
  /// list to generate a rollout plan.
  /// Structure is documented below.
  final pulumi.Input<List<SaaSLocation>?>? locations,

  /// Identifier. The resource name (full URI of the resource) following the standard naming
  /// scheme:
  /// "projects/{project}/locations/{location}/saas/{saas}"
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The ID value for the new saas.
  final pulumi.Input<String?>? saasId,

  /// State of the Saas. It is always `STATE_ACTIVE` if
  /// `application_template.revision` is empty.
  /// Possible values:
  /// STATE_UNSPECIFIED
  /// STATE_TYPE_UNSPECIFIED
  /// STATE_ACTIVE
  /// STATE_RUNNING
  /// STATE_FAILED
  final pulumi.Input<String?>? state,

  /// The unique identifier of the resource. UID is unique in the time
  /// and space for this resource within the scope of the service. It is
  /// typically generated by the server on successful creation of a resource
  /// and must not be changed. UID is used to uniquely identify resources
  /// with resource name reuses. This should be a UUID4.
  final pulumi.Input<String?>? uid,

  /// The timestamp when the resource was last updated. Any
  /// change to the resource made by users must refresh this value.
  /// Changes to a resource made by the service should refresh this value.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'applicationTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            SaaSApplicationTemplate,
            Map<String, dynamic>
          >(applicationTemplate, (value) => value.toMap()),
      'blueprintRepo': ?blueprintRepo,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SaaSCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<SaaSCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<SaaSError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) => pulumi.Input.encodeList<SaaSError, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SaaSLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<SaaSLocation, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'saasId': ?saasId,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      applicationTemplate: pulumi.decodeOptionalObjectInput(
        map['applicationTemplate'],
        SaaSApplicationTemplate.fromMap,
      ),
      blueprintRepo: pulumi.decodeOptionalInput(
        map['blueprintRepo'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, SaaSCondition.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, SaaSError.fromMap),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, SaaSLocation.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      saasId: pulumi.decodeOptionalInput(map['saasId'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
