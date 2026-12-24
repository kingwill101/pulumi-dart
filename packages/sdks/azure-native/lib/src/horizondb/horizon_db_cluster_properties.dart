// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizon_db_cluster_parameter_group_connection_properties.dart';

/// Properties of a HorizonDB cluster.
class const HorizonDbClusterProperties({
  /// The administrator login name.
  required final pulumi.Input<String> administratorLogin,

  /// The administrator login password.
  final pulumi.Input<String?>? administratorLoginPassword,

  /// The mode to create a new HorizonDB cluster.
  final pulumi.Input<dynamic>? createMode,

  /// Defines connection to a parameter group.
  final pulumi.Input<HorizonDbClusterParameterGroupConnectionProperties?>?
  parameterGroup,

  /// Restore point creation time specifying the time to restore from.
  final pulumi.Input<String?>? pointInTimeUTC,

  /// The pool name for restore or replica operations.
  final pulumi.Input<String?>? poolName,

  /// The processor type for the HorizonDB cluster.
  final pulumi.Input<String?>? processorType,

  /// Number of replicas.
  final pulumi.Input<int?>? replicaCount,

  /// The source cluster resource ID for restore or replica creation.
  final pulumi.Input<String?>? sourceClusterResourceId,

  /// Number of vCores.
  final pulumi.Input<int?>? vCores,

  /// The version of the HorizonDB cluster.
  final pulumi.Input<String?>? version,

  /// Defines how replicas are placed across availability zones.
  final pulumi.Input<dynamic>? zonePlacementPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': administratorLogin,
      'administratorLoginPassword': ?administratorLoginPassword,
      'createMode': ?createMode,
      'parameterGroup':
          ?pulumi.Input.mapOptionalInputValue<
            HorizonDbClusterParameterGroupConnectionProperties,
            Map<String, dynamic>
          >(parameterGroup, (value) => value.toMap()),
      'pointInTimeUTC': ?pointInTimeUTC,
      'poolName': ?poolName,
      'processorType': ?processorType,
      'replicaCount': ?replicaCount,
      'sourceClusterResourceId': ?sourceClusterResourceId,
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
      administratorLoginPassword: pulumi.decodeOptionalInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      parameterGroup: pulumi.decodeOptionalObjectInput(
        map['parameterGroup'],
        HorizonDbClusterParameterGroupConnectionProperties.fromMap,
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
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      sourceClusterResourceId: pulumi.decodeOptionalInput(
        map['sourceClusterResourceId'],
        pulumi.decodeString,
      ),
      vCores: pulumi.decodeOptionalInput(map['vCores'], pulumi.decodeInt),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zonePlacementPolicy: pulumi.decodeOptionalInput(
        map['zonePlacementPolicy'],
        (value) => value,
      ),
    );
  }
}
