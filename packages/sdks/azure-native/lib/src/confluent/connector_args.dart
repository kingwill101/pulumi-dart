// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_info_base.dart';

/// {@template pulumi_confluent_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_confluent_connector_args_doc}
class const ConnectorArgs({
  /// Confluent kafka or schema registry cluster id
  required final pulumi.Input<String> clusterId,

  /// Connector Info Base
  final pulumi.Input<ConnectorInfoBase?>? connectorBasicInfo,

  /// Confluent connector name
  final pulumi.Input<String?>? connectorName,

  /// Connector Service type info base properties.
  final pulumi.Input<dynamic>? connectorServiceTypeInfo,

  /// Confluent environment id
  required final pulumi.Input<String> environmentId,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The connection information consumed by applications.
  final pulumi.Input<dynamic>? partnerConnectorInfo,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'connectorBasicInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorInfoBase,
            Map<String, dynamic>
          >(connectorBasicInfo, (value) => value.toMap()),
      'connectorName': ?connectorName,
      'connectorServiceTypeInfo': ?connectorServiceTypeInfo,
      'environmentId': environmentId,
      'organizationName': organizationName,
      'partnerConnectorInfo': ?partnerConnectorInfo,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      connectorBasicInfo: pulumi.decodeOptionalObjectInput(
        map['connectorBasicInfo'],
        ConnectorInfoBase.fromMap,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorServiceTypeInfo: pulumi.decodeOptionalInput(
        map['connectorServiceTypeInfo'],
        (value) => value,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      partnerConnectorInfo: pulumi.decodeOptionalInput(
        map['partnerConnectorInfo'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
