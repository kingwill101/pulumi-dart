// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_config_response_composer_v1beta1.dart';
import 'encryption_config_response_composer_v1beta1.dart';
import 'maintenance_window_response_composer_v1beta1.dart';
import 'master_authorized_networks_config_response_composer_v1beta1.dart';
import 'node_config_response_composer_v1beta1.dart';
import 'private_environment_config_response_composer_v1beta1.dart';
import 'recovery_config_response_composer_v1beta1.dart';
import 'software_config_response_composer_v1beta1.dart';
import 'web_server_config_response_composer_v1beta1.dart';
import 'web_server_network_access_control_response_composer_v1beta1.dart';
import 'workloads_config_response_composer_v1beta1.dart';

/// Configuration information for an environment.
class const EnvironmentConfigResponseComposerV1beta1({
  /// The 'bring your own identity' variant of the URI of the Apache Airflow Web UI hosted within this environment, to be accessed with external identities using workforce identity federation (see [Access environments with workforce identity federation](/composer/docs/composer-2/access-environments-with-workforce-identity-federation)).
  required final pulumi.Input<String> airflowByoidUri,

  /// The URI of the Apache Airflow Web UI hosted within this environment (see [Airflow web interface](/composer/docs/how-to/accessing/airflow-web-interface)).
  required final pulumi.Input<String> airflowUri,

  /// The Cloud Storage prefix of the DAGs for this environment. Although Cloud Storage objects reside in a flat namespace, a hierarchical file tree can be simulated using "/"-delimited object name prefixes. DAG objects for this environment reside in a simulated directory with the given prefix.
  required final pulumi.Input<String> dagGcsPrefix,

  /// Optional. The configuration settings for Cloud SQL instance used internally by Apache Airflow software.
  required final pulumi.Input<DatabaseConfigResponseComposerV1beta1>
  databaseConfig,

  /// Optional. The encryption options for the Cloud Composer environment and its dependencies. Cannot be updated.
  required final pulumi.Input<EncryptionConfigResponseComposerV1beta1>
  encryptionConfig,

  /// Optional. The size of the Cloud Composer environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<String> environmentSize,

  /// The Kubernetes Engine cluster used to run this environment.
  required final pulumi.Input<String> gkeCluster,

  /// Optional. The maintenance window is the period when Cloud Composer components may undergo maintenance. It is defined so that maintenance is not executed during peak hours or critical time periods. The system will not be under maintenance for every occurrence of this window, but when maintenance is planned, it will be scheduled during the window. The maintenance window period must encompass at least 12 hours per week. This may be split into multiple chunks, each with a size of at least 4 hours. If this value is omitted, Cloud Composer components may be subject to maintenance at any time.
  required final pulumi.Input<MaintenanceWindowResponseComposerV1beta1>
  maintenanceWindow,

  /// Optional. The configuration options for GKE cluster master authorized networks. By default master authorized networks feature is: - in case of private environment: enabled with no external networks allowlisted. - in case of public environment: disabled.
  required final pulumi.Input<
    MasterAuthorizedNetworksConfigResponseComposerV1beta1
  >
  masterAuthorizedNetworksConfig,

  /// The configuration used for the Kubernetes Engine cluster.
  required final pulumi.Input<NodeConfigResponseComposerV1beta1> nodeConfig,

  /// The number of nodes in the Kubernetes Engine cluster that will be used to run this environment. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<int> nodeCount,

  /// The configuration used for the Private IP Cloud Composer environment.
  required final pulumi.Input<PrivateEnvironmentConfigResponseComposerV1beta1>
  privateEnvironmentConfig,

  /// Optional. The Recovery settings configuration of an environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<RecoveryConfigResponseComposerV1beta1>
  recoveryConfig,

  /// Optional. Resilience mode of the Cloud Composer Environment. This field is supported for Cloud Composer environments in versions composer-2.2.0-airflow-*.*.* and newer.
  required final pulumi.Input<String> resilienceMode,

  /// The configuration settings for software inside the environment.
  required final pulumi.Input<SoftwareConfigResponseComposerV1beta1>
  softwareConfig,

  /// Optional. The configuration settings for the Airflow web server App Engine instance. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<WebServerConfigResponseComposerV1beta1>
  webServerConfig,

  /// Optional. The network-level access control policy for the Airflow web server. If unspecified, no network-level access restrictions will be applied.
  required final pulumi.Input<
    WebServerNetworkAccessControlResponseComposerV1beta1
  >
  webServerNetworkAccessControl,

  /// Optional. The workloads configuration settings for the GKE cluster associated with the Cloud Composer environment. The GKE cluster runs Airflow scheduler, web server and workers workloads. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  required final pulumi.Input<WorkloadsConfigResponseComposerV1beta1>
  workloadsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowByoidUri': airflowByoidUri,
      'airflowUri': airflowUri,
      'dagGcsPrefix': dagGcsPrefix,
      'databaseConfig':
          pulumi.Input.mapInputValue<
            DatabaseConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(databaseConfig, (value) => value.toMap()),
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'environmentSize': environmentSize,
      'gkeCluster': gkeCluster,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponseComposerV1beta1,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'masterAuthorizedNetworksConfig':
          pulumi.Input.mapInputValue<
            MasterAuthorizedNetworksConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(masterAuthorizedNetworksConfig, (value) => value.toMap()),
      'nodeConfig':
          pulumi.Input.mapInputValue<
            NodeConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'nodeCount': nodeCount,
      'privateEnvironmentConfig':
          pulumi.Input.mapInputValue<
            PrivateEnvironmentConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(privateEnvironmentConfig, (value) => value.toMap()),
      'recoveryConfig':
          pulumi.Input.mapInputValue<
            RecoveryConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(recoveryConfig, (value) => value.toMap()),
      'resilienceMode': resilienceMode,
      'softwareConfig':
          pulumi.Input.mapInputValue<
            SoftwareConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'webServerConfig':
          pulumi.Input.mapInputValue<
            WebServerConfigResponseComposerV1beta1,
            Map<String, dynamic>
          >(webServerConfig, (value) => value.toMap()),
      'webServerNetworkAccessControl':
          pulumi.Input.mapInputValue<
            WebServerNetworkAccessControlResponseComposerV1beta1,
            Map<String, dynamic>
          >(webServerNetworkAccessControl, (value) => value.toMap()),
      'workloadsConfig':
          pulumi.Input.mapInputValue<
            WorkloadsConfigResponseComposerV1beta1,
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
        DatabaseConfigResponseComposerV1beta1.fromMap,
      ),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponseComposerV1beta1.fromMap,
      ),
      environmentSize: pulumi.decodeInput(
        map['environmentSize'],
        pulumi.decodeString,
      ),
      gkeCluster: pulumi.decodeInput(map['gkeCluster'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowResponseComposerV1beta1.fromMap,
      ),
      masterAuthorizedNetworksConfig: pulumi.decodeObjectInput(
        map['masterAuthorizedNetworksConfig'],
        MasterAuthorizedNetworksConfigResponseComposerV1beta1.fromMap,
      ),
      nodeConfig: pulumi.decodeObjectInput(
        map['nodeConfig'],
        NodeConfigResponseComposerV1beta1.fromMap,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      privateEnvironmentConfig: pulumi.decodeObjectInput(
        map['privateEnvironmentConfig'],
        PrivateEnvironmentConfigResponseComposerV1beta1.fromMap,
      ),
      recoveryConfig: pulumi.decodeObjectInput(
        map['recoveryConfig'],
        RecoveryConfigResponseComposerV1beta1.fromMap,
      ),
      resilienceMode: pulumi.decodeInput(
        map['resilienceMode'],
        pulumi.decodeString,
      ),
      softwareConfig: pulumi.decodeObjectInput(
        map['softwareConfig'],
        SoftwareConfigResponseComposerV1beta1.fromMap,
      ),
      webServerConfig: pulumi.decodeObjectInput(
        map['webServerConfig'],
        WebServerConfigResponseComposerV1beta1.fromMap,
      ),
      webServerNetworkAccessControl: pulumi.decodeObjectInput(
        map['webServerNetworkAccessControl'],
        WebServerNetworkAccessControlResponseComposerV1beta1.fromMap,
      ),
      workloadsConfig: pulumi.decodeObjectInput(
        map['workloadsConfig'],
        WorkloadsConfigResponseComposerV1beta1.fromMap,
      ),
    );
  }
}
