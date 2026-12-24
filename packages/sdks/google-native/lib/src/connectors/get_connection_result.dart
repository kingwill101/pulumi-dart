// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_response.dart';
import 'config_variable_response.dart';
import 'connection_status_response.dart';
import 'connector_version_infra_config_response.dart';
import 'connectors_log_config_response.dart';
import 'destination_config_response.dart';
import 'eventing_config_response.dart';
import 'eventing_runtime_data_response.dart';
import 'lock_config_response.dart';
import 'node_config_response.dart';
import 'ssl_config_response.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// Optional. Configuration for establishing the connection's authentication with an external system.
  final AuthConfigResponse? authConfig,

  /// Optional. Configuration for configuring the connection with an external system.
  final List<ConfigVariableResponse>? configVariables,

  /// Connection revision. This field is only updated when the connection is created or updated by User.
  final String? connectionRevision,

  /// Connector version on which the connection is created. The format is: projects/*/locations/*/providers/*/connectors/*/versions/* Only global location is supported for ConnectorVersion resource.
  final String? connectorVersion,

  /// Infra configs supported by Connector Version.
  final ConnectorVersionInfraConfigResponse? connectorVersionInfraConfig,

  /// Flag to mark the version indicating the launch stage.
  final String? connectorVersionLaunchStage,

  /// Created time.
  final String? createTime,

  /// Optional. Description of the resource.
  final String? description,

  /// Optional. Configuration of the Connector's destination. Only accepted for Connectors that accepts user defined destination(s).
  final List<DestinationConfigResponse>? destinationConfigs,

  /// GCR location where the envoy image is stored. formatted like: gcr.io/{bucketName}/{imageName}
  final String? envoyImageLocation,

  /// Optional. Eventing config of a connection
  final EventingConfigResponse? eventingConfig,

  /// Optional. Eventing enablement type. Will be nil if eventing is not enabled.
  final String? eventingEnablementType,

  /// Eventing Runtime Data.
  final EventingRuntimeDataResponse? eventingRuntimeData,

  /// GCR location where the runtime image is stored. formatted like: gcr.io/{bucketName}/{imageName}
  final String? imageLocation,

  /// Is trusted tester program enabled for the project.
  final bool? isTrustedTester,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Optional. Configuration that indicates whether or not the Connection can be edited.
  final LockConfigResponse? lockConfig,

  /// Optional. Log configuration for the connection.
  final ConnectorsLogConfigResponse? logConfig,

  /// Resource name of the Connection. Format: projects/{project}/locations/{location}/connections/{connection}
  final String? name,

  /// Optional. Node configuration for the connection.
  final NodeConfigResponse? nodeConfig,

  /// Optional. Service account needed for runtime plane to access Google Cloud resources.
  final String? serviceAccount,

  /// The name of the Service Directory service name. Used for Private Harpoon to resolve the ILB address. e.g. "projects/cloud-connectors-e2e-testing/locations/us-central1/namespaces/istio-system/services/istio-ingressgateway-connectors"
  final String? serviceDirectory,

  /// Optional. Ssl config of a connection
  final SslConfigResponse? sslConfig,

  /// Current status of the connection.
  final ConnectionStatusResponse? status,

  /// This subscription type enum states the subscription type of the project.
  final String? subscriptionType,

  /// Optional. Suspended indicates if a user has suspended a connection or not.
  final bool? suspended,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig': ?authConfig?.toMap(),
      'configVariables': ?switch (configVariables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ConfigVariableResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'connectionRevision': ?connectionRevision,
      'connectorVersion': ?connectorVersion,
      'connectorVersionInfraConfig': ?connectorVersionInfraConfig?.toMap(),
      'connectorVersionLaunchStage': ?connectorVersionLaunchStage,
      'createTime': ?createTime,
      'description': ?description,
      'destinationConfigs': ?switch (destinationConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DestinationConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'envoyImageLocation': ?envoyImageLocation,
      'eventingConfig': ?eventingConfig?.toMap(),
      'eventingEnablementType': ?eventingEnablementType,
      'eventingRuntimeData': ?eventingRuntimeData?.toMap(),
      'imageLocation': ?imageLocation,
      'isTrustedTester': ?isTrustedTester,
      'labels': ?labels,
      'lockConfig': ?lockConfig?.toMap(),
      'logConfig': ?logConfig?.toMap(),
      'name': ?name,
      'nodeConfig': ?nodeConfig?.toMap(),
      'serviceAccount': ?serviceAccount,
      'serviceDirectory': ?serviceDirectory,
      'sslConfig': ?sslConfig?.toMap(),
      'status': ?status?.toMap(),
      'subscriptionType': ?subscriptionType,
      'suspended': ?suspended,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeNullableObject(
        map['authConfig'],
        AuthConfigResponse.fromMap,
      ),
      configVariables: pulumi.decodeOptional(
        map['configVariables'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigVariableResponse.fromMap),
      ),
      connectionRevision: pulumi.decodeOptional(
        map['connectionRevision'],
        pulumi.decodeString,
      ),
      connectorVersion: pulumi.decodeOptional(
        map['connectorVersion'],
        pulumi.decodeString,
      ),
      connectorVersionInfraConfig: pulumi.decodeNullableObject(
        map['connectorVersionInfraConfig'],
        ConnectorVersionInfraConfigResponse.fromMap,
      ),
      connectorVersionLaunchStage: pulumi.decodeOptional(
        map['connectorVersionLaunchStage'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationConfigs: pulumi.decodeOptional(
        map['destinationConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, DestinationConfigResponse.fromMap),
      ),
      envoyImageLocation: pulumi.decodeOptional(
        map['envoyImageLocation'],
        pulumi.decodeString,
      ),
      eventingConfig: pulumi.decodeNullableObject(
        map['eventingConfig'],
        EventingConfigResponse.fromMap,
      ),
      eventingEnablementType: pulumi.decodeOptional(
        map['eventingEnablementType'],
        pulumi.decodeString,
      ),
      eventingRuntimeData: pulumi.decodeNullableObject(
        map['eventingRuntimeData'],
        EventingRuntimeDataResponse.fromMap,
      ),
      imageLocation: pulumi.decodeOptional(
        map['imageLocation'],
        pulumi.decodeString,
      ),
      isTrustedTester: pulumi.decodeOptional(
        map['isTrustedTester'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lockConfig: pulumi.decodeNullableObject(
        map['lockConfig'],
        LockConfigResponse.fromMap,
      ),
      logConfig: pulumi.decodeNullableObject(
        map['logConfig'],
        ConnectorsLogConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        NodeConfigResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceDirectory: pulumi.decodeOptional(
        map['serviceDirectory'],
        pulumi.decodeString,
      ),
      sslConfig: pulumi.decodeNullableObject(
        map['sslConfig'],
        SslConfigResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ConnectionStatusResponse.fromMap,
      ),
      subscriptionType: pulumi.decodeOptional(
        map['subscriptionType'],
        pulumi.decodeString,
      ),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
