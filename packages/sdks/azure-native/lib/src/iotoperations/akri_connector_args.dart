// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_iotoperations_akri_connector_args_doc}
/// The set of arguments for AkriConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_akri_connector_args_doc}
class const AkriConnectorArgs({
  /// Name of AkriConnectorTemplate resource.
  required final pulumi.Input<String> akriConnectorTemplateName,

  /// Name of AkriConnector resource.
  final pulumi.Input<String?>? connectorName,

  /// Edge location of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'akriConnectorTemplateName': akriConnectorTemplateName,
      'connectorName': ?connectorName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      akriConnectorTemplateName: pulumi.decodeInput(
        map['akriConnectorTemplateName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
