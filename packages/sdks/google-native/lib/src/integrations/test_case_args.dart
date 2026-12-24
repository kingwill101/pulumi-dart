// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_integration_parameter.dart';
import 'google_cloud_integrations_v1alpha_test_task_config.dart';
import 'test_case_database_persistence_policy.dart';

/// {@template pulumi_integrations_v1alpha_test_case_args_doc}
/// The set of arguments for TestCase.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_test_case_args_doc}
class const TestCaseArgs({
  /// Auto-generated.
  final pulumi.Input<String?>? createTime,

  /// Optional. The creator's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? creatorEmail,

  /// Optional. Various policies for how to persist the test execution info including execution info, execution export info, execution metadata index and execution param index..
  final pulumi.Input<TestCaseDatabasePersistencePolicy?>?
  databasePersistencePolicy,

  /// Optional. Description of the test case.
  final pulumi.Input<String?>? description,

  /// The display name of test case.
  required final pulumi.Input<String> displayName,
  required final pulumi.Input<String> integrationId,

  /// The last modifer's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? lastModifierEmail,
  final pulumi.Input<String?>? location,

  /// Optional. The edit lock holder's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? lockHolderEmail,
  final pulumi.Input<String?>? project,

  /// Required. Required
  required final pulumi.Input<String> testCaseId,

  /// Optional. Parameters that are expected to be passed to the test case when the test case is triggered. This gives the user the ability to provide default values. This should include all the output variables of the trigger as input variables.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaIntegrationParameter>?>?
  testInputParameters,

  /// Optional. However, the test case doesn't mock or assert anything without test_task_configs.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaTestTaskConfig>?>?
  testTaskConfigs,

  /// This defines the trigger ID in workflow which is considered to be executed as starting point of the test case
  required final pulumi.Input<String> triggerId,

  /// Auto-generated.
  final pulumi.Input<String?>? updateTime,
  required final pulumi.Input<String> versionId,

  /// ID of the workflow with which this test case is associated
  final pulumi.Input<String?>? workflowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creatorEmail': ?creatorEmail,
      'databasePersistencePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TestCaseDatabasePersistencePolicy,
            String
          >(databasePersistencePolicy, (value) => value.wireValue),
      'description': ?description,
      'displayName': displayName,
      'integrationId': integrationId,
      'lastModifierEmail': ?lastModifierEmail,
      'location': ?location,
      'lockHolderEmail': ?lockHolderEmail,
      'project': ?project,
      'testCaseId': testCaseId,
      'testInputParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaIntegrationParameter>,
            List<Map<String, dynamic>>
          >(
            testInputParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaIntegrationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testTaskConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaTestTaskConfig>,
            List<Map<String, dynamic>>
          >(
            testTaskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaTestTaskConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerId': triggerId,
      'updateTime': ?updateTime,
      'versionId': versionId,
      'workflowId': ?workflowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creatorEmail: pulumi.decodeOptionalInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      databasePersistencePolicy: pulumi.decodeEnumOptionalInput(
        map['databasePersistencePolicy'],
        TestCaseDatabasePersistencePolicy.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      lastModifierEmail: pulumi.decodeOptionalInput(
        map['lastModifierEmail'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockHolderEmail: pulumi.decodeOptionalInput(
        map['lockHolderEmail'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      testCaseId: pulumi.decodeInput(map['testCaseId'], pulumi.decodeString),
      testInputParameters: pulumi.decodeOptionalInput(
        map['testInputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaIntegrationParameter.fromMap,
        ),
      ),
      testTaskConfigs: pulumi.decodeOptionalInput(
        map['testTaskConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaTestTaskConfig.fromMap,
        ),
      ),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      workflowId: pulumi.decodeOptionalInput(
        map['workflowId'],
        pulumi.decodeString,
      ),
    );
  }
}
