// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_teardown.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config.dart';
import 'enterprise_crm_frontends_eventbus_proto_trigger_config.dart';
import 'enterprise_crm_frontends_eventbus_proto_workflow_parameters.dart';
import 'google_cloud_integrations_v1alpha_cloud_logging_details.dart';
import 'google_cloud_integrations_v1alpha_error_catcher_config.dart';
import 'google_cloud_integrations_v1alpha_integration_parameter.dart';
import 'google_cloud_integrations_v1alpha_task_config.dart';
import 'google_cloud_integrations_v1alpha_trigger_config.dart';
import 'version_database_persistence_policy.dart';
import 'version_origin.dart';

/// {@template pulumi_integrations_v1alpha_version_args_doc}
/// The set of arguments for Version.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_version_args_doc}
class const VersionArgs({
  /// Optional. Cloud Logging details for the integration version
  final pulumi.Input<GoogleCloudIntegrationsV1alphaCloudLoggingDetails?>?
  cloudLoggingDetails,

  /// Optional. Optional. Indicates if sample workflow should be created.
  final pulumi.Input<bool?>? createSampleIntegrations,

  /// Optional. Flag to disable database persistence for execution data, including event execution info, execution export info, execution metadata index and execution param index.
  final pulumi.Input<VersionDatabasePersistencePolicy?>?
  databasePersistencePolicy,

  /// Optional. The integration description.
  final pulumi.Input<String?>? description,

  /// Optional. Error Catch Task configuration for the integration. It's optional.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaErrorCatcherConfig>?>?
  errorCatcherConfigs,
  required final pulumi.Input<String> integrationId,

  /// Optional. Parameters that are expected to be passed to the integration when an event is triggered. This consists of all the parameters that are expected in the integration execution. This gives the user the ability to provide default values, add information like PII and also provide data types of each parameter.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaIntegrationParameter>?>?
  integrationParameters,

  /// Optional. Parameters that are expected to be passed to the integration when an event is triggered. This consists of all the parameters that are expected in the integration execution. This gives the user the ability to provide default values, add information like PII and also provide data types of each parameter.
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoWorkflowParameters?>?
  integrationParametersInternal,

  /// Optional. The last modifier's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? lastModifierEmail,
  final pulumi.Input<String?>? location,

  /// Optional. The edit lock holder's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? lockHolder,

  /// Set this flag to true, if draft version is to be created for a brand new integration. False, if the request is for an existing integration. For backward compatibility reasons, even if this flag is set to `false` and no existing integration is found, a new draft integration will still be created.
  final pulumi.Input<bool?>? newIntegration,

  /// Optional. The origin that indicates where this integration is coming from.
  final pulumi.Input<VersionOrigin?>? origin,

  /// Optional. The id of the template which was used to create this integration_version.
  final pulumi.Input<String?>? parentTemplateId,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,

  /// Optional. The run-as service account email, if set and auth config is not configured, that will be used to generate auth token to be used in Connector task, Rest caller task and Cloud function task.
  final pulumi.Input<String?>? runAsServiceAccount,

  /// Optional. An increasing sequence that is set when a new snapshot is created. The last created snapshot can be identified by [workflow_name, org_id latest(snapshot_number)]. However, last created snapshot need not be same as the HEAD. So users should always use "HEAD" tag to identify the head.
  final pulumi.Input<String?>? snapshotNumber,

  /// Optional. Task configuration for the integration. It's optional, but the integration doesn't do anything without task_configs.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaTaskConfig>?>?
  taskConfigs,

  /// Optional. Task configuration for the integration. It's optional, but the integration doesn't do anything without task_configs.
  final pulumi.Input<List<EnterpriseCrmFrontendsEventbusProtoTaskConfig>?>?
  taskConfigsInternal,

  /// Optional. Contains a graph of tasks that will be executed before putting the event in a terminal state (SUCCEEDED/FAILED/FATAL), regardless of success or failure, similar to "finally" in code.
  final pulumi.Input<EnterpriseCrmEventbusProtoTeardown?>? teardown,

  /// Optional. Trigger configurations.
  final pulumi.Input<List<GoogleCloudIntegrationsV1alphaTriggerConfig>?>?
  triggerConfigs,

  /// Optional. Trigger configurations.
  final pulumi.Input<List<EnterpriseCrmFrontendsEventbusProtoTriggerConfig>?>?
  triggerConfigsInternal,

  /// Optional. A user-defined label that annotates an integration version. Typically, this is only set when the integration version is created.
  final pulumi.Input<String?>? userLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLoggingDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaCloudLoggingDetails,
            Map<String, dynamic>
          >(cloudLoggingDetails, (value) => value.toMap()),
      'createSampleIntegrations': ?createSampleIntegrations,
      'databasePersistencePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VersionDatabasePersistencePolicy,
            String
          >(databasePersistencePolicy, (value) => value.wireValue),
      'description': ?description,
      'errorCatcherConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaErrorCatcherConfig>,
            List<Map<String, dynamic>>
          >(
            errorCatcherConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaErrorCatcherConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integrationId': integrationId,
      'integrationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaIntegrationParameter>,
            List<Map<String, dynamic>>
          >(
            integrationParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaIntegrationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integrationParametersInternal':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoWorkflowParameters,
            Map<String, dynamic>
          >(integrationParametersInternal, (value) => value.toMap()),
      'lastModifierEmail': ?lastModifierEmail,
      'location': ?location,
      'lockHolder': ?lockHolder,
      'newIntegration': ?newIntegration,
      'origin': ?pulumi.Input.mapOptionalInputValue<VersionOrigin, String>(
        origin,
        (value) => value.wireValue,
      ),
      'parentTemplateId': ?parentTemplateId,
      'productId': productId,
      'project': ?project,
      'runAsServiceAccount': ?runAsServiceAccount,
      'snapshotNumber': ?snapshotNumber,
      'taskConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaTaskConfig>,
            List<Map<String, dynamic>>
          >(
            taskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaTaskConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskConfigsInternal':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmFrontendsEventbusProtoTaskConfig>,
            List<Map<String, dynamic>>
          >(
            taskConfigsInternal,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoTaskConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'teardown':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoTeardown,
            Map<String, dynamic>
          >(teardown, (value) => value.toMap()),
      'triggerConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudIntegrationsV1alphaTriggerConfig>,
            List<Map<String, dynamic>>
          >(
            triggerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaTriggerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerConfigsInternal':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmFrontendsEventbusProtoTriggerConfig>,
            List<Map<String, dynamic>>
          >(
            triggerConfigsInternal,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoTriggerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userLabel': ?userLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLoggingDetails: pulumi.decodeOptionalObjectInput(
        map['cloudLoggingDetails'],
        GoogleCloudIntegrationsV1alphaCloudLoggingDetails.fromMap,
      ),
      createSampleIntegrations: pulumi.decodeOptionalInput(
        map['createSampleIntegrations'],
        pulumi.decodeBool,
      ),
      databasePersistencePolicy: pulumi.decodeEnumOptionalInput(
        map['databasePersistencePolicy'],
        VersionDatabasePersistencePolicy.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      errorCatcherConfigs: pulumi.decodeOptionalInput(
        map['errorCatcherConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaErrorCatcherConfig.fromMap,
        ),
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      integrationParameters: pulumi.decodeOptionalInput(
        map['integrationParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaIntegrationParameter.fromMap,
        ),
      ),
      integrationParametersInternal: pulumi.decodeOptionalObjectInput(
        map['integrationParametersInternal'],
        EnterpriseCrmFrontendsEventbusProtoWorkflowParameters.fromMap,
      ),
      lastModifierEmail: pulumi.decodeOptionalInput(
        map['lastModifierEmail'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockHolder: pulumi.decodeOptionalInput(
        map['lockHolder'],
        pulumi.decodeString,
      ),
      newIntegration: pulumi.decodeOptionalInput(
        map['newIntegration'],
        pulumi.decodeBool,
      ),
      origin: pulumi.decodeEnumOptionalInput(
        map['origin'],
        VersionOrigin.fromValue,
      ),
      parentTemplateId: pulumi.decodeOptionalInput(
        map['parentTemplateId'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runAsServiceAccount: pulumi.decodeOptionalInput(
        map['runAsServiceAccount'],
        pulumi.decodeString,
      ),
      snapshotNumber: pulumi.decodeOptionalInput(
        map['snapshotNumber'],
        pulumi.decodeString,
      ),
      taskConfigs: pulumi.decodeOptionalInput(
        map['taskConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaTaskConfig.fromMap,
        ),
      ),
      taskConfigsInternal: pulumi.decodeOptionalInput(
        map['taskConfigsInternal'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoTaskConfig.fromMap,
        ),
      ),
      teardown: pulumi.decodeOptionalObjectInput(
        map['teardown'],
        EnterpriseCrmEventbusProtoTeardown.fromMap,
      ),
      triggerConfigs: pulumi.decodeOptionalInput(
        map['triggerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaTriggerConfig.fromMap,
        ),
      ),
      triggerConfigsInternal: pulumi.decodeOptionalInput(
        map['triggerConfigsInternal'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoTriggerConfig.fromMap,
        ),
      ),
      userLabel: pulumi.decodeOptionalInput(
        map['userLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
