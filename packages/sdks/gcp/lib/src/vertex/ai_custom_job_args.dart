// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_encryption_spec.dart';
import 'ai_custom_job_job_spec.dart';

/// {@template pulumi_vertex_ai_custom_job_ai_custom_job_args_doc}
/// The set of arguments for AiCustomJob.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_custom_job_ai_custom_job_args_doc}
class const AiCustomJobArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the CustomJob.
  /// The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key options for a CustomJob.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobEncryptionSpec?>? encryptionSpec,

  /// Job spec.
  /// Structure is documented below.
  required final pulumi.Input<AiCustomJobJobSpec> jobSpec,

  /// The labels with user-defined metadata to organize CustomJobs.
  /// Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed.
  /// See https://goo.gl/xmQnxf for more information and examples of labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Google Cloud region to run the custom job in.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'jobSpec':
          pulumi.Input.mapInputValue<AiCustomJobJobSpec, Map<String, dynamic>>(
            jobSpec,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiCustomJobEncryptionSpec.fromMap,
      ),
      jobSpec: pulumi.decodeObjectInput(
        map['jobSpec'],
        AiCustomJobJobSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
