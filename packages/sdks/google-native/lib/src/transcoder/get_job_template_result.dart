// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_config_response.dart';

/// Result data returned by getJobTemplate.
class const GetJobTemplateResult({
  /// The configuration for this template.
  final JobConfigResponse? config,

  /// The labels associated with this job template. You can use these to organize and group your job templates.
  final Map<String, String>? labels,

  /// The resource name of the job template. Format: `projects/{project_number}/locations/{location}/jobTemplates/{job_template}`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config?.toMap(),
      'labels': ?labels,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeNullableObject(
        map['config'],
        JobConfigResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
