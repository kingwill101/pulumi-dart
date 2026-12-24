// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_kind_app_params.dart';
import 'unit_kind_application_template_component.dart';
import 'unit_kind_dependency.dart';
import 'unit_kind_input_variable_mapping.dart';
import 'unit_kind_output_variable_mapping.dart';

/// {@template pulumi_saasruntime_unit_kind_unit_kind_args_doc}
/// The set of arguments for UnitKind.
/// {@endtemplate}
/// {@macro pulumi_saasruntime_unit_kind_unit_kind_args_doc}
class const UnitKindArgs({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Parameters for creating an App Hub Application for the Units of this
  /// UnitKind.
  /// Structure is documented below.
  final pulumi.Input<UnitKindAppParams?>? appParams,

  /// Reference to a component and revision in a composite Application Design
  /// Center ApplicationTemplate.
  /// Structure is documented below.
  final pulumi.Input<UnitKindApplicationTemplateComponent?>?
  applicationTemplateComponent,

  /// A reference to the Release object to use as default for creating new units
  /// of this UnitKind.
  /// If not specified, a new unit must explicitly reference which release to use
  /// for its creation.
  final pulumi.Input<String?>? defaultRelease,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// List of other unit kinds that this release will depend on. Dependencies
  /// will be automatically provisioned if not found. Maximum 10.
  /// Structure is documented below.
  final pulumi.Input<List<UnitKindDependency>?>? dependencies,

  /// List of inputVariables for this release that will either be retrieved from
  /// a dependency’s outputVariables, or will be passed on to a dependency’s
  /// inputVariables. Maximum 100.
  /// Structure is documented below.
  final pulumi.Input<List<UnitKindInputVariableMapping>?>?
  inputVariableMappings,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// List of outputVariables for this unit kind will be passed to this unit's
  /// outputVariables. Maximum 100.
  /// Structure is documented below.
  final pulumi.Input<List<UnitKindOutputVariableMapping>?>?
  outputVariableMappings,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A reference to the Saas that defines the product (managed service) that
  /// the producer wants to manage with App Lifecycle Manager. Part of the App Lifecycle Manager
  /// common data model. Immutable once set.
  required final pulumi.Input<String> saas,

  /// The ID value for the new unit kind.
  required final pulumi.Input<String> unitKindId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'appParams':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindAppParams,
            Map<String, dynamic>
          >(appParams, (value) => value.toMap()),
      'applicationTemplateComponent':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindApplicationTemplateComponent,
            Map<String, dynamic>
          >(applicationTemplateComponent, (value) => value.toMap()),
      'defaultRelease': ?defaultRelease,
      'deletionPolicy': ?deletionPolicy,
      'dependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<UnitKindDependency>,
            List<Map<String, dynamic>>
          >(
            dependencies,
            (value) =>
                pulumi.Input.encodeList<
                  UnitKindDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputVariableMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<UnitKindInputVariableMapping>,
            List<Map<String, dynamic>>
          >(
            inputVariableMappings,
            (value) =>
                pulumi.Input.encodeList<
                  UnitKindInputVariableMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': location,
      'outputVariableMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<UnitKindOutputVariableMapping>,
            List<Map<String, dynamic>>
          >(
            outputVariableMappings,
            (value) =>
                pulumi.Input.encodeList<
                  UnitKindOutputVariableMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'saas': saas,
      'unitKindId': unitKindId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appParams: pulumi.decodeOptionalObjectInput(
        map['appParams'],
        UnitKindAppParams.fromMap,
      ),
      applicationTemplateComponent: pulumi.decodeOptionalObjectInput(
        map['applicationTemplateComponent'],
        UnitKindApplicationTemplateComponent.fromMap,
      ),
      defaultRelease: pulumi.decodeOptionalInput(
        map['defaultRelease'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dependencies: pulumi.decodeOptionalInput(
        map['dependencies'],
        (value) => pulumi.decodeObjectList(value, UnitKindDependency.fromMap),
      ),
      inputVariableMappings: pulumi.decodeOptionalInput(
        map['inputVariableMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          UnitKindInputVariableMapping.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      outputVariableMappings: pulumi.decodeOptionalInput(
        map['outputVariableMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          UnitKindOutputVariableMapping.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      saas: pulumi.decodeInput(map['saas'], pulumi.decodeString),
      unitKindId: pulumi.decodeInput(map['unitKindId'], pulumi.decodeString),
    );
  }
}
