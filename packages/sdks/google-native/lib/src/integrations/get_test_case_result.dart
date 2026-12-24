// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_integration_parameter_response.dart';
import 'google_cloud_integrations_v1alpha_test_task_config_response.dart';

/// Result data returned by getTestCase.
class const GetTestCaseResult({
  /// Auto-generated.
  final String? createTime,

  /// Optional. The creator's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final String? creatorEmail,

  /// Optional. Various policies for how to persist the test execution info including execution info, execution export info, execution metadata index and execution param index..
  final String? databasePersistencePolicy,

  /// Optional. Description of the test case.
  final String? description,

  /// The display name of test case.
  final String? displayName,

  /// The last modifer's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final String? lastModifierEmail,

  /// Optional. The edit lock holder's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final String? lockHolderEmail,

  /// Auto-generated primary key.
  final String? name,

  /// Optional. Parameters that are expected to be passed to the test case when the test case is triggered. This gives the user the ability to provide default values. This should include all the output variables of the trigger as input variables.
  final List<GoogleCloudIntegrationsV1alphaIntegrationParameterResponse>?
  testInputParameters,

  /// Optional. However, the test case doesn't mock or assert anything without test_task_configs.
  final List<GoogleCloudIntegrationsV1alphaTestTaskConfigResponse>?
  testTaskConfigs,

  /// This defines the trigger ID in workflow which is considered to be executed as starting point of the test case
  final String? triggerId,

  /// Auto-generated.
  final String? updateTime,

  /// ID of the workflow with which this test case is associated
  final String? workflowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creatorEmail': ?creatorEmail,
      'databasePersistencePolicy': ?databasePersistencePolicy,
      'description': ?description,
      'displayName': ?displayName,
      'lastModifierEmail': ?lastModifierEmail,
      'lockHolderEmail': ?lockHolderEmail,
      'name': ?name,
      'testInputParameters': ?switch (testInputParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudIntegrationsV1alphaIntegrationParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'testTaskConfigs': ?switch (testTaskConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudIntegrationsV1alphaTestTaskConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'triggerId': ?triggerId,
      'updateTime': ?updateTime,
      'workflowId': ?workflowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creatorEmail: pulumi.decodeOptional(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      databasePersistencePolicy: pulumi.decodeOptional(
        map['databasePersistencePolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastModifierEmail: pulumi.decodeOptional(
        map['lastModifierEmail'],
        pulumi.decodeString,
      ),
      lockHolderEmail: pulumi.decodeOptional(
        map['lockHolderEmail'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      testInputParameters: pulumi.decodeOptional(
        map['testInputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaIntegrationParameterResponse.fromMap,
        ),
      ),
      testTaskConfigs: pulumi.decodeOptional(
        map['testTaskConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaTestTaskConfigResponse.fromMap,
        ),
      ),
      triggerId: pulumi.decodeOptional(map['triggerId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workflowId: pulumi.decodeOptional(map['workflowId'], pulumi.decodeString),
    );
  }
}
