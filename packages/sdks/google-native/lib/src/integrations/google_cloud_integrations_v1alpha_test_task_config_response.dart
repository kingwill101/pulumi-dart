// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_assertion_response.dart';
import 'google_cloud_integrations_v1alpha_mock_config_response.dart';

/// The task mock configuration details and assertions for functional tests. Next available id: 5
class const GoogleCloudIntegrationsV1alphaTestTaskConfigResponse({
  /// Optional. List of conditions or expressions which should be evaluated to true unless there is a bug/problem in the integration. These are evaluated one the task execution is completed as per the mock strategy in test case
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaAssertionResponse>
  >
  assertions,

  /// Optional. Defines how to mock the given task during test execution
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaMockConfigResponse>
  mockConfig,

  /// This defines in the test case, the task name in integration which will be mocked by this test task config
  required final pulumi.Input<String> task,

  /// This defines in the test case, the task in integration which will be mocked by this test task config
  required final pulumi.Input<String> taskNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaAssertionResponse>,
            List<Map<String, dynamic>>
          >(
            assertions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaAssertionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mockConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaMockConfigResponse,
            Map<String, dynamic>
          >(mockConfig, (value) => value.toMap()),
      'task': task,
      'taskNumber': taskNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertions: pulumi.decodeInput(
        map['assertions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaAssertionResponse.fromMap,
        ),
      ),
      mockConfig: pulumi.decodeObjectInput(
        map['mockConfig'],
        GoogleCloudIntegrationsV1alphaMockConfigResponse.fromMap,
      ),
      task: pulumi.decodeInput(map['task'], pulumi.decodeString),
      taskNumber: pulumi.decodeInput(map['taskNumber'], pulumi.decodeString),
    );
  }
}
