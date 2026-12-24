// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_digital_twins_endpoint_args_doc}
/// The set of arguments for DigitalTwinsEndpoint.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_digital_twins_endpoint_args_doc}
class const DigitalTwinsEndpointArgs({
  /// Name of Endpoint Resource.
  final pulumi.Input<String?>? endpointName,

  /// DigitalTwinsInstance endpoint resource properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group that contains the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': ?endpointName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
