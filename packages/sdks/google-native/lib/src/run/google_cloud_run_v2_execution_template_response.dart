// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_task_template_response.dart';

/// ExecutionTemplate describes the data an execution should have when created from a template.
class const GoogleCloudRunV2ExecutionTemplateResponse({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects. Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected. All system annotations in v1 now have a corresponding field in v2 ExecutionTemplate. This field follows Kubernetes annotations' namespacing, limits, and rules.
  required final pulumi.Input<Map<String, String>> annotations,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component, environment, state, etc. For more information, visit https://cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels. Cloud Run API v2 does not support labels with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected. All system labels in v1 now have a corresponding field in v2 ExecutionTemplate.
  required final pulumi.Input<Map<String, String>> labels,

  /// Specifies the maximum desired number of tasks the execution should run at given time. Must be &lt;= task_count. When the job is run, if this field is 0 or unset, the maximum possible value will be used for that execution. The actual number of tasks running in steady state will be less than this number when there are fewer tasks waiting to be completed remaining, i.e. when the work left to do is less than max parallelism.
  required final pulumi.Input<int> parallelism,

  /// Specifies the desired number of tasks the execution should run. Setting to 1 means that parallelism is limited to 1 and the success of that task signals the success of the execution. Defaults to 1.
  required final pulumi.Input<int> taskCount,

  /// Describes the task(s) that will be created when executing an execution.
  required final pulumi.Input<GoogleCloudRunV2TaskTemplateResponse> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'labels': labels,
      'parallelism': parallelism,
      'taskCount': taskCount,
      'template':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2TaskTemplateResponse,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parallelism: pulumi.decodeInput(map['parallelism'], pulumi.decodeInt),
      taskCount: pulumi.decodeInput(map['taskCount'], pulumi.decodeInt),
      template: pulumi.decodeObjectInput(
        map['template'],
        GoogleCloudRunV2TaskTemplateResponse.fromMap,
      ),
    );
  }
}
