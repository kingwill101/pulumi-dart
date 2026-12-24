// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data.dart';

/// {@template pulumi_emrcontainers_job_template_job_template_args_doc}
/// The set of arguments for JobTemplate.
/// {@endtemplate}
/// {@macro pulumi_emrcontainers_job_template_job_template_args_doc}
class const JobTemplateArgs({
  /// The job template data which holds values of StartJobRun API request.
  required final pulumi.Input<JobTemplateJobTemplateData> jobTemplateData,

  /// The KMS key ARN used to encrypt the job template.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The specified name of the job template.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobTemplateData':
          pulumi.Input.mapInputValue<
            JobTemplateJobTemplateData,
            Map<String, dynamic>
          >(jobTemplateData, (value) => value.toMap()),
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobTemplateData: pulumi.decodeObjectInput(
        map['jobTemplateData'],
        JobTemplateJobTemplateData.fromMap,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
