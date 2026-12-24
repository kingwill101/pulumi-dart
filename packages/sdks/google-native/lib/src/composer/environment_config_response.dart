// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_config_response.dart';
import 'encryption_config_response.dart';
import 'maintenance_window_response.dart';
import 'master_authorized_networks_config_response.dart';
import 'node_config_response.dart';
import 'private_environment_config_response.dart';
import 'recovery_config_response.dart';
import 'software_config_response.dart';
import 'web_server_config_response.dart';
import 'web_server_network_access_control_response.dart';
import 'workloads_config_response.dart';

/// Configuration information for an environment.
class const EnvironmentConfigResponse({
  /// The 'bring your own identity' variant of the URI of the Apache Airflow Web UI hosted within this environment, to be accessed with external identities using workforce identity federation (see [Access environments with workforce identity federation](/composer/docs/composer-2/access-environments-with-workforce-identity-federation)).
  required final pulumi.Input<String> airflowByoidUri,

  /// The URI of the Apache Airflow Web UI hosted within this environment (see [Airflow web interface](/composer/docs/how-to/accessing/airflow-web-interface)).
  required final pulumi.Input<String> airflowUri,

  /// The Cloud Storage prefix of the DAGs for this environment. Although Cloud Storage objects reside in a flat namespace, a hierarchical file tree can be simulated using "/"-delimited object name prefixes. DAG objects for this environment reside in a simulated directory with the given prefix.
  required final pulumi.Input<String> dagGcsPrefix,

  /// Optional. The configuration settings for Cloud SQL instance used internally by Apache Airflow software.
  required final pulumi.Input<DatabaseConfigResponse> databaseConfig,

  /// Optional. The encryption options for the Cloud Composer environment and its dependencies. Cannot be updated.
  required final pulumi.Input<EncryptionConfigResponse> encryptionConfig,

  /// Optional. The size of the Cloud Composer environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<String> environmentSize,

  /// The Kubernetes Engine cluster used to run this environment.
  required final pulumi.Input<String> gkeCluster,

  /// Optional. The maintenance window is the period when Cloud Composer components may undergo maintenance. It is defined so that maintenance is not executed during peak hours or critical time periods. The system will not be under maintenance for every occurrence of this window, but when maintenance is planned, it will be scheduled during the window. The maintenance window period must encompass at least 12 hours per week. This may be split into multiple chunks, each with a size of at least 4 hours. If this value is omitted, the default value for maintenance window will be applied. The default value is Saturday and Sunday 00-06 GMT.
  required final pulumi.Input<MaintenanceWindowResponse> maintenanceWindow,

  /// Optional. The configuration options for GKE cluster master authorized networks. By default master authorized networks feature is: - in case of private environment: enabled with no external networks allowlisted. - in case of public environment: disabled.
  required final pulumi.Input<MasterAuthorizedNetworksConfigResponse>
  masterAuthorizedNetworksConfig,

  /// The configuration used for the Kubernetes Engine cluster.
  required final pulumi.Input<NodeConfigResponse> nodeConfig,

  /// The number of nodes in the Kubernetes Engine cluster that will be used to run this environment. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<int> nodeCount,

  /// The configuration used for the Private IP Cloud Composer environment.
  required final pulumi.Input<PrivateEnvironmentConfigResponse>
  privateEnvironmentConfig,

  /// Optional. The Recovery settings configuration of an environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<RecoveryConfigResponse> recoveryConfig,

  /// Optional. Resilience mode of the Cloud Composer Environment. This field is supported for Cloud Composer environments in versions composer-2.2.0-airflow-*.*.* and newer.
  required final pulumi.Input<String> resilienceMode,

  /// The configuration settings for software inside the environment.
  required final pulumi.Input<SoftwareConfigResponse> softwareConfig,

  /// Optional. The configuration settings for the Airflow web server App Engine instance.
  required final pulumi.Input<WebServerConfigResponse> webServerConfig,

  /// Optional. The network-level access control policy for the Airflow web server. If unspecified, no network-level access restrictions will be applied.
  required final pulumi.Input<WebServerNetworkAccessControlResponse>
  webServerNetworkAccessControl,

  /// Optional. The workloads configuration settings for the GKE cluster associated with the Cloud Composer environment. The GKE cluster runs Airflow scheduler, web server and workers workloads. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<WorkloadsConfigResponse> workloadsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowByoidUri': airflowByoidUri,
      'airflowUri': airflowUri,
      'dagGcsPrefix': dagGcsPrefix,
      'databaseConfig':
          pulumi.Input.mapInputValue<
            DatabaseConfigResponse,
            Map<String, dynamic>
          >(databaseConfig, (value) => value.toMap()),
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponse,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'environmentSize': environmentSize,
      'gkeCluster': gkeCluster,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponse,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'masterAuthorizedNetworksConfig':
          pulumi.Input.mapInputValue<
            MasterAuthorizedNetworksConfigResponse,
            Map<String, dynamic>
          >(masterAuthorizedNetworksConfig, (value) => value.toMap()),
      'nodeConfig':
          pulumi.Input.mapInputValue<NodeConfigResponse, Map<String, dynamic>>(
            nodeConfig,
            (value) => value.toMap(),
          ),
      'nodeCount': nodeCount,
      'privateEnvironmentConfig':
          pulumi.Input.mapInputValue<
            PrivateEnvironmentConfigResponse,
            Map<String, dynamic>
          >(privateEnvironmentConfig, (value) => value.toMap()),
      'recoveryConfig':
          pulumi.Input.mapInputValue<
            RecoveryConfigResponse,
            Map<String, dynamic>
          >(recoveryConfig, (value) => value.toMap()),
      'resilienceMode': resilienceMode,
      'softwareConfig':
          pulumi.Input.mapInputValue<
            SoftwareConfigResponse,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'webServerConfig':
          pulumi.Input.mapInputValue<
            WebServerConfigResponse,
            Map<String, dynamic>
          >(webServerConfig, (value) => value.toMap()),
      'webServerNetworkAccessControl':
          pulumi.Input.mapInputValue<
            WebServerNetworkAccessControlResponse,
            Map<String, dynamic>
          >(webServerNetworkAccessControl, (value) => value.toMap()),
      'workloadsConfig':
          pulumi.Input.mapInputValue<
            WorkloadsConfigResponse,
            Map<String, dynamic>
          >(workloadsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airflowByoidUri: pulumi.decodeInput(
        map['airflowByoidUri'],
        pulumi.decodeString,
      ),
      airflowUri: pulumi.decodeInput(map['airflowUri'], pulumi.decodeString),
      dagGcsPrefix: pulumi.decodeInput(
        map['dagGcsPrefix'],
        pulumi.decodeString,
      ),
      databaseConfig: pulumi.decodeObjectInput(
        map['databaseConfig'],
        DatabaseConfigResponse.fromMap,
      ),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      environmentSize: pulumi.decodeInput(
        map['environmentSize'],
        pulumi.decodeString,
      ),
      gkeCluster: pulumi.decodeInput(map['gkeCluster'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
      ),
      masterAuthorizedNetworksConfig: pulumi.decodeObjectInput(
        map['masterAuthorizedNetworksConfig'],
        MasterAuthorizedNetworksConfigResponse.fromMap,
      ),
      nodeConfig: pulumi.decodeObjectInput(
        map['nodeConfig'],
        NodeConfigResponse.fromMap,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      privateEnvironmentConfig: pulumi.decodeObjectInput(
        map['privateEnvironmentConfig'],
        PrivateEnvironmentConfigResponse.fromMap,
      ),
      recoveryConfig: pulumi.decodeObjectInput(
        map['recoveryConfig'],
        RecoveryConfigResponse.fromMap,
      ),
      resilienceMode: pulumi.decodeInput(
        map['resilienceMode'],
        pulumi.decodeString,
      ),
      softwareConfig: pulumi.decodeObjectInput(
        map['softwareConfig'],
        SoftwareConfigResponse.fromMap,
      ),
      webServerConfig: pulumi.decodeObjectInput(
        map['webServerConfig'],
        WebServerConfigResponse.fromMap,
      ),
      webServerNetworkAccessControl: pulumi.decodeObjectInput(
        map['webServerNetworkAccessControl'],
        WebServerNetworkAccessControlResponse.fromMap,
      ),
      workloadsConfig: pulumi.decodeObjectInput(
        map['workloadsConfig'],
        WorkloadsConfigResponse.fromMap,
      ),
    );
  }
}
