// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config.dart';
import 'connection_config_variable.dart';
import 'connection_connector_version_infra_config.dart';
import 'connection_destination_config.dart';
import 'connection_eventing_config.dart';
import 'connection_eventing_runtime_data.dart';
import 'connection_lock_config.dart';
import 'connection_log_config.dart';
import 'connection_node_config.dart';
import 'connection_ssl_config.dart';
import 'connection_status.dart';
import 'connection_traffic_shaping_config.dart';

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// Async operations enabled for the connection. If Async Operations is enabled, Connection allows the customers to initiate async long running operations using the actions API.
  final pulumi.Input<bool?>? asyncOperationsEnabled,

  /// authConfig for the connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfig?>? authConfig,

  /// Auth override enabled for the connection. If Auth Override is enabled, Connection allows the backend service auth to be overridden in the entities/actions API.
  final pulumi.Input<bool?>? authOverrideEnabled,

  /// Config Variables for the connection.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionConfigVariable>?>? configVariables,

  /// Connection revision. This field is only updated when the connection is created or updated by User.
  final pulumi.Input<String?>? connectionRevision,

  /// connectorVersion of the Connector.
  final pulumi.Input<String?>? connectorVersion,

  /// This configuration provides infra configs like rate limit threshold which need to be configurable for every connector version.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionConnectorVersionInfraConfig>?>?
  connectorVersionInfraConfigs,

  /// Flag to mark the version indicating the launch stage.
  final pulumi.Input<String?>? connectorVersionLaunchStage,

  /// Time the Namespace was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An arbitrary description for the Connection.
  final pulumi.Input<String?>? description,

  /// Define the Connectors target endpoint.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionDestinationConfig>?>? destinationConfigs,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Eventing Configuration of a connection
  /// Structure is documented below.
  final pulumi.Input<ConnectionEventingConfig?>? eventingConfig,

  /// Eventing enablement type. Will be nil if eventing is not enabled.
  /// Possible values are: `EVENTING_AND_CONNECTION`, `ONLY_EVENTING`.
  final pulumi.Input<String?>? eventingEnablementType,

  /// Eventing Runtime Data.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionEventingRuntimeData>?>?
  eventingRuntimeDatas,

  /// Resource labels to represent user provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location in which Connection needs to be created.
  final pulumi.Input<String?>? location,

  /// Determines whether or no a connection is locked. If locked, a reason must be specified.
  /// Structure is documented below.
  final pulumi.Input<ConnectionLockConfig?>? lockConfig,

  /// Log configuration for the connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionLogConfig?>? logConfig,

  /// Name of Connection needs to be created.
  final pulumi.Input<String?>? name,

  /// Node configuration for the connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionNodeConfig?>? nodeConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Service account needed for runtime plane to access Google Cloud resources.
  final pulumi.Input<String?>? serviceAccount,

  /// The name of the Service Directory service name. Used for Private Harpoon to resolve the ILB address.
  /// e.g. "projects/cloud-connectors-e2e-testing/locations/us-central1/namespaces/istio-system/services/istio-ingressgateway-connectors"
  final pulumi.Input<String?>? serviceDirectory,

  /// SSL Configuration of a connection
  /// Structure is documented below.
  final pulumi.Input<ConnectionSslConfig?>? sslConfig,

  /// (Output)
  /// Current status of eventing.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionStatus>?>? statuses,

  /// This subscription type enum states the subscription type of the project.
  final pulumi.Input<String?>? subscriptionType,

  /// Suspended indicates if a user has suspended a connection or not.
  final pulumi.Input<bool?>? suspended,

  /// Traffic shaping configuration for the connection. Client specifies the throttling configuration for Connector API calls.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionTrafficShapingConfig>?>?
  trafficShapingConfigs,

  /// Time the Namespace was updated in UTC.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncOperationsEnabled': ?asyncOperationsEnabled,
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'authOverrideEnabled': ?authOverrideEnabled,
      'configVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionConfigVariable>,
            List<Map<String, dynamic>>
          >(
            configVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionConfigVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionRevision': ?connectionRevision,
      'connectorVersion': ?connectorVersion,
      'connectorVersionInfraConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionConnectorVersionInfraConfig>,
            List<Map<String, dynamic>>
          >(
            connectorVersionInfraConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionConnectorVersionInfraConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectorVersionLaunchStage': ?connectorVersionLaunchStage,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destinationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionDestinationConfig>,
            List<Map<String, dynamic>>
          >(
            destinationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionDestinationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'effectiveLabels': ?effectiveLabels,
      'eventingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfig,
            Map<String, dynamic>
          >(eventingConfig, (value) => value.toMap()),
      'eventingEnablementType': ?eventingEnablementType,
      'eventingRuntimeDatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionEventingRuntimeData>,
            List<Map<String, dynamic>>
          >(
            eventingRuntimeDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionEventingRuntimeData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'lockConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionLockConfig,
            Map<String, dynamic>
          >(lockConfig, (value) => value.toMap()),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'name': ?name,
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'serviceAccount': ?serviceAccount,
      'serviceDirectory': ?serviceDirectory,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSslConfig,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<ConnectionStatus, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subscriptionType': ?subscriptionType,
      'suspended': ?suspended,
      'trafficShapingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionTrafficShapingConfig>,
            List<Map<String, dynamic>>
          >(
            trafficShapingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionTrafficShapingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncOperationsEnabled: pulumi.decodeOptionalInput(
        map['asyncOperationsEnabled'],
        pulumi.decodeBool,
      ),
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        ConnectionAuthConfig.fromMap,
      ),
      authOverrideEnabled: pulumi.decodeOptionalInput(
        map['authOverrideEnabled'],
        pulumi.decodeBool,
      ),
      configVariables: pulumi.decodeOptionalInput(
        map['configVariables'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionConfigVariable.fromMap),
      ),
      connectionRevision: pulumi.decodeOptionalInput(
        map['connectionRevision'],
        pulumi.decodeString,
      ),
      connectorVersion: pulumi.decodeOptionalInput(
        map['connectorVersion'],
        pulumi.decodeString,
      ),
      connectorVersionInfraConfigs: pulumi.decodeOptionalInput(
        map['connectorVersionInfraConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionConnectorVersionInfraConfig.fromMap,
        ),
      ),
      connectorVersionLaunchStage: pulumi.decodeOptionalInput(
        map['connectorVersionLaunchStage'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationConfigs: pulumi.decodeOptionalInput(
        map['destinationConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionDestinationConfig.fromMap),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      eventingConfig: pulumi.decodeOptionalObjectInput(
        map['eventingConfig'],
        ConnectionEventingConfig.fromMap,
      ),
      eventingEnablementType: pulumi.decodeOptionalInput(
        map['eventingEnablementType'],
        pulumi.decodeString,
      ),
      eventingRuntimeDatas: pulumi.decodeOptionalInput(
        map['eventingRuntimeDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionEventingRuntimeData.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockConfig: pulumi.decodeOptionalObjectInput(
        map['lockConfig'],
        ConnectionLockConfig.fromMap,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        ConnectionLogConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        ConnectionNodeConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceDirectory: pulumi.decodeOptionalInput(
        map['serviceDirectory'],
        pulumi.decodeString,
      ),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        ConnectionSslConfig.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, ConnectionStatus.fromMap),
      ),
      subscriptionType: pulumi.decodeOptionalInput(
        map['subscriptionType'],
        pulumi.decodeString,
      ),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
      trafficShapingConfigs: pulumi.decodeOptionalInput(
        map['trafficShapingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionTrafficShapingConfig.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
