// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config.dart';
import 'template_template_metadata.dart';

/// {@template pulumi_modelarmor_template_template_args_doc}
/// The set of arguments for Template.
/// {@endtemplate}
/// {@macro pulumi_modelarmor_template_template_args_doc}
class const TemplateArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Filters configuration.
  /// Structure is documented below.
  required final pulumi.Input<TemplateFilterConfig> filterConfig,

  /// Labels as key value pairs
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Id of the requesting object
  /// If auto-generating Id server-side, remove this field and
  /// templateId from the methodSignature of Create RPC
  required final pulumi.Input<String> templateId,

  /// Message describing TemplateMetadata
  /// Structure is documented below.
  final pulumi.Input<TemplateTemplateMetadata?>? templateMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'filterConfig':
          pulumi.Input.mapInputValue<
            TemplateFilterConfig,
            Map<String, dynamic>
          >(filterConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'templateId': templateId,
      'templateMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateTemplateMetadata,
            Map<String, dynamic>
          >(templateMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      filterConfig: pulumi.decodeObjectInput(
        map['filterConfig'],
        TemplateFilterConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      templateMetadata: pulumi.decodeOptionalObjectInput(
        map['templateMetadata'],
        TemplateTemplateMetadata.fromMap,
      ),
    );
  }
}
