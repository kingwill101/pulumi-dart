// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizon_db_cluster_parameter_group_connection_properties_response.dart';
import 'network_response.dart';

/// Properties of a HorizonDB cluster.
class const HorizonDbClusterPropertiesResponse({
  /// The administrator login name.
  required final pulumi.Input<String> administratorLogin,

  /// The mode to create a new HorizonDB cluster.
  final pulumi.Input<String?>? createMode,

  /// The fully qualified domain name of the cluster.
  required final pulumi.Input<String> fullyQualifiedDomainName,

  /// The network related info.
  final pulumi.Input<NetworkResponse?>? network,

  /// Defines connection to a parameter group.
  final pulumi.Input<
    HorizonDbClusterParameterGroupConnectionPropertiesResponse?
  >?
  parameterGroup,

  /// Restore point creation time specifying the time to restore from.
  final pulumi.Input<String?>? pointInTimeUTC,

  /// The pool name for restore or replica operations.
  final pulumi.Input<String?>? poolName,

  /// The processor type for the HorizonDB cluster.
  final pulumi.Input<String?>? processorType,

  /// The provisioning state of the cluster.
  required final pulumi.Input<String> provisioningState,

  /// The fully qualified domain name used for readonly endpoint for the cluster.
  required final pulumi.Input<String> readonlyEndpoint,

  /// Number of replicas.
  final pulumi.Input<int?>? replicaCount,

  /// The source cluster resource ID for restore or replica creation.
  final pulumi.Input<String?>? sourceClusterResourceId,

  /// Current state of the cluster.
  required final pulumi.Input<String> state,

  /// Number of vCores.
  final pulumi.Input<int?>? vCores,

  /// The version of the HorizonDB cluster.
  final pulumi.Input<String?>? version,

  /// Defines how replicas are placed across availability zones.
  final pulumi.Input<String?>? zonePlacementPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': administratorLogin,
      'createMode': ?createMode,
      'fullyQualifiedDomainName': fullyQualifiedDomainName,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'parameterGroup':
          ?pulumi.Input.mapOptionalInputValue<
            HorizonDbClusterParameterGroupConnectionPropertiesResponse,
            Map<String, dynamic>
          >(parameterGroup, (value) => value.toMap()),
      'pointInTimeUTC': ?pointInTimeUTC,
      'poolName': ?poolName,
      'processorType': ?processorType,
      'provisioningState': provisioningState,
      'readonlyEndpoint': readonlyEndpoint,
      'replicaCount': ?replicaCount,
      'sourceClusterResourceId': ?sourceClusterResourceId,
      'state': state,
      'vCores': ?vCores,
      'version': ?version,
      'zonePlacementPolicy': ?zonePlacementPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        NetworkResponse.fromMap,
      ),
      parameterGroup: pulumi.decodeOptionalObjectInput(
        map['parameterGroup'],
        HorizonDbClusterParameterGroupConnectionPropertiesResponse.fromMap,
      ),
      pointInTimeUTC: pulumi.decodeOptionalInput(
        map['pointInTimeUTC'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      processorType: pulumi.decodeOptionalInput(
        map['processorType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      readonlyEndpoint: pulumi.decodeInput(
        map['readonlyEndpoint'],
        pulumi.decodeString,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      sourceClusterResourceId: pulumi.decodeOptionalInput(
        map['sourceClusterResourceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vCores: pulumi.decodeOptionalInput(map['vCores'], pulumi.decodeInt),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zonePlacementPolicy: pulumi.decodeOptionalInput(
        map['zonePlacementPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
