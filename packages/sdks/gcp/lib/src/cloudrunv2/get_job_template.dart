// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template.dart';

class const GetJobTemplate({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  ///
  /// Cloud Run API v2 does not support annotations with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system annotations in v1 now have a corresponding field in v2 ExecutionTemplate.
  ///
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  required final pulumi.Input<Map<String, String>> annotations,

  /// If true, the system will start the execution within the next 12 hours depending on available capacity.
  required final pulumi.Input<bool> delayExecution,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter,
  /// or break down billing charges by team, component, environment, state, etc. For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or
  /// https://cloud.google.com/run/docs/configuring/labels.
  ///
  /// Cloud Run API v2 does not support labels with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system labels in v1 now have a corresponding field in v2 ExecutionTemplate.
  required final pulumi.Input<Map<String, String>> labels,

  /// Specifies the maximum desired number of tasks the execution should run at given time. Must be &lt;= taskCount. When the job is run, if this field is 0 or unset, the maximum possible value will be used for that execution. The actual number of tasks running in steady state will be less than this number when there are fewer tasks waiting to be completed remaining, i.e. when the work left to do is less than max parallelism.
  required final pulumi.Input<int> parallelism,

  /// Specifies the desired number of tasks the execution should run. Setting to 1 means that parallelism is limited to 1 and the success of that task signals the success of the execution. More info: https://kubernetes.io/docs/concepts/workloads/controllers/jobs-run-to-completion/
  required final pulumi.Input<int> taskCount,

  /// Describes the task(s) that will be created when executing an execution
  required final pulumi.Input<List<GetJobTemplateTemplate>> templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'delayExecution': delayExecution,
      'labels': labels,
      'parallelism': parallelism,
      'taskCount': taskCount,
      'templates':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      delayExecution: pulumi.decodeInput(
        map['delayExecution'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parallelism: pulumi.decodeInput(map['parallelism'], pulumi.decodeInt),
      taskCount: pulumi.decodeInput(map['taskCount'], pulumi.decodeInt),
      templates: pulumi.decodeInput(
        map['templates'],
        (value) =>
            pulumi.decodeObjectList(value, GetJobTemplateTemplate.fromMap),
      ),
    );
  }
}
