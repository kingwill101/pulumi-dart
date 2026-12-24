// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_data_retention_config.dart';
import 'get_environment_config_database_config.dart';
import 'get_environment_config_encryption_config.dart';
import 'get_environment_config_maintenance_window.dart';
import 'get_environment_config_master_authorized_networks_config.dart';
import 'get_environment_config_node_config.dart';
import 'get_environment_config_private_environment_config.dart';
import 'get_environment_config_recovery_config.dart';
import 'get_environment_config_software_config.dart';
import 'get_environment_config_web_server_config.dart';
import 'get_environment_config_web_server_network_access_control.dart';
import 'get_environment_config_workloads_config.dart';

class const GetEnvironmentConfig({
  /// The URI of the Apache Airflow Web UI hosted within the
  /// environment.
  required final pulumi.Input<String> airflowUri,

  /// The Cloud Storage prefix of the DAGs for the environment.
  required final pulumi.Input<String> dagGcsPrefix,

  /// The configuration setting for Airflow data retention mechanism. This field is supported for Cloud Composer environments in versions composer-2.0.32-airflow-2.1.4. or newer
  required final pulumi.Input<List<GetEnvironmentConfigDataRetentionConfig>>
  dataRetentionConfigs,

  /// The configuration of Cloud SQL instance that is used by the Apache Airflow software. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<List<GetEnvironmentConfigDatabaseConfig>>
  databaseConfigs,

  /// Optional. If true, builds performed during operations that install Python packages have only private connectivity to Google services. If false, the builds also have access to the internet.
  required final pulumi.Input<bool> enablePrivateBuildsOnly,

  /// Optional. If true, a private Composer environment will be created.
  required final pulumi.Input<bool> enablePrivateEnvironment,

  /// The encryption options for the Composer environment and its dependencies.
  required final pulumi.Input<List<GetEnvironmentConfigEncryptionConfig>>
  encryptionConfigs,

  /// The size of the Cloud Composer environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<String> environmentSize,

  /// The Kubernetes Engine cluster used to run the environment.
  required final pulumi.Input<String> gkeCluster,

  /// The configuration for Cloud Composer maintenance window.
  required final pulumi.Input<List<GetEnvironmentConfigMaintenanceWindow>>
  maintenanceWindows,

  /// Configuration options for the master authorized networks feature. Enabled master authorized networks will disallow all external traffic to access Kubernetes master through HTTPS except traffic from the given CIDR blocks, Google Compute Engine Public IPs and Google Prod IPs.
  required final pulumi.Input<
    List<GetEnvironmentConfigMasterAuthorizedNetworksConfig>
  >
  masterAuthorizedNetworksConfigs,

  /// The configuration used for the Kubernetes Engine cluster.
  required final pulumi.Input<List<GetEnvironmentConfigNodeConfig>> nodeConfigs,

  /// The number of nodes in the Kubernetes Engine cluster that will be used to run this environment. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<int> nodeCount,

  /// The configuration used for the Private IP Cloud Composer environment.
  required final pulumi.Input<
    List<GetEnvironmentConfigPrivateEnvironmentConfig>
  >
  privateEnvironmentConfigs,

  /// The recovery configuration settings for the Cloud Composer environment
  required final pulumi.Input<List<GetEnvironmentConfigRecoveryConfig>>
  recoveryConfigs,

  /// Whether high resilience is enabled or not. This field is supported for Cloud Composer environments in versions composer-2.1.15-airflow-*.*.* and newer.
  required final pulumi.Input<String> resilienceMode,

  /// The configuration settings for software inside the environment.
  required final pulumi.Input<List<GetEnvironmentConfigSoftwareConfig>>
  softwareConfigs,

  /// The configuration settings for the Airflow web server App Engine instance. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<List<GetEnvironmentConfigWebServerConfig>>
  webServerConfigs,

  /// Network-level access control policy for the Airflow web server.
  required final pulumi.Input<
    List<GetEnvironmentConfigWebServerNetworkAccessControl>
  >
  webServerNetworkAccessControls,

  /// The workloads configuration settings for the GKE cluster associated with the Cloud Composer environment. Supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<List<GetEnvironmentConfigWorkloadsConfig>>
  workloadsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowUri': airflowUri,
      'dagGcsPrefix': dagGcsPrefix,
      'dataRetentionConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigDataRetentionConfig>,
            List<Map<String, dynamic>>
          >(
            dataRetentionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigDataRetentionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigDatabaseConfig>,
            List<Map<String, dynamic>>
          >(
            databaseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigDatabaseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enablePrivateBuildsOnly': enablePrivateBuildsOnly,
      'enablePrivateEnvironment': enablePrivateEnvironment,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentSize': environmentSize,
      'gkeCluster': gkeCluster,
      'maintenanceWindows':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigMaintenanceWindow>,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'masterAuthorizedNetworksConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigMasterAuthorizedNetworksConfig>,
            List<Map<String, dynamic>>
          >(
            masterAuthorizedNetworksConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigMasterAuthorizedNetworksConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigNodeConfig>,
            List<Map<String, dynamic>>
          >(
            nodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeCount': nodeCount,
      'privateEnvironmentConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigPrivateEnvironmentConfig>,
            List<Map<String, dynamic>>
          >(
            privateEnvironmentConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigPrivateEnvironmentConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigRecoveryConfig>,
            List<Map<String, dynamic>>
          >(
            recoveryConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigRecoveryConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resilienceMode': resilienceMode,
      'softwareConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigSoftwareConfig>,
            List<Map<String, dynamic>>
          >(
            softwareConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigSoftwareConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webServerConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWebServerConfig>,
            List<Map<String, dynamic>>
          >(
            webServerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWebServerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webServerNetworkAccessControls':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWebServerNetworkAccessControl>,
            List<Map<String, dynamic>>
          >(
            webServerNetworkAccessControls,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWebServerNetworkAccessControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadsConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigWorkloadsConfig>,
            List<Map<String, dynamic>>
          >(
            workloadsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWorkloadsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airflowUri: pulumi.decodeInput(map['airflowUri'], pulumi.decodeString),
      dagGcsPrefix: pulumi.decodeInput(
        map['dagGcsPrefix'],
        pulumi.decodeString,
      ),
      dataRetentionConfigs: pulumi.decodeInput(
        map['dataRetentionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigDataRetentionConfig.fromMap,
        ),
      ),
      databaseConfigs: pulumi.decodeInput(
        map['databaseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigDatabaseConfig.fromMap,
        ),
      ),
      enablePrivateBuildsOnly: pulumi.decodeInput(
        map['enablePrivateBuildsOnly'],
        pulumi.decodeBool,
      ),
      enablePrivateEnvironment: pulumi.decodeInput(
        map['enablePrivateEnvironment'],
        pulumi.decodeBool,
      ),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigEncryptionConfig.fromMap,
        ),
      ),
      environmentSize: pulumi.decodeInput(
        map['environmentSize'],
        pulumi.decodeString,
      ),
      gkeCluster: pulumi.decodeInput(map['gkeCluster'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigMaintenanceWindow.fromMap,
        ),
      ),
      masterAuthorizedNetworksConfigs: pulumi.decodeInput(
        map['masterAuthorizedNetworksConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigMasterAuthorizedNetworksConfig.fromMap,
        ),
      ),
      nodeConfigs: pulumi.decodeInput(
        map['nodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigNodeConfig.fromMap,
        ),
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      privateEnvironmentConfigs: pulumi.decodeInput(
        map['privateEnvironmentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigPrivateEnvironmentConfig.fromMap,
        ),
      ),
      recoveryConfigs: pulumi.decodeInput(
        map['recoveryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigRecoveryConfig.fromMap,
        ),
      ),
      resilienceMode: pulumi.decodeInput(
        map['resilienceMode'],
        pulumi.decodeString,
      ),
      softwareConfigs: pulumi.decodeInput(
        map['softwareConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigSoftwareConfig.fromMap,
        ),
      ),
      webServerConfigs: pulumi.decodeInput(
        map['webServerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWebServerConfig.fromMap,
        ),
      ),
      webServerNetworkAccessControls: pulumi.decodeInput(
        map['webServerNetworkAccessControls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWebServerNetworkAccessControl.fromMap,
        ),
      ),
      workloadsConfigs: pulumi.decodeInput(
        map['workloadsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWorkloadsConfig.fromMap,
        ),
      ),
    );
  }
}
