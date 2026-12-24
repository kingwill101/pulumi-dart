// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_configuration.dart';
import 'extended_location.dart';

/// {@template pulumi_app_connected_environment_args_doc}
/// The set of arguments for ConnectedEnvironment.
/// {@endtemplate}
/// {@macro pulumi_app_connected_environment_args_doc}
class const ConnectedEnvironmentArgs({
  /// Name of the connectedEnvironment.
  final pulumi.Input<String?>? connectedEnvironmentName,

  /// Custom domain configuration for the environment
  final pulumi.Input<CustomDomainConfiguration?>? customDomainConfiguration,

  /// Application Insights connection string used by Dapr to export Service to Service communication telemetry
  final pulumi.Input<String?>? daprAIConnectionString,

  /// The complex type of the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Static IP of the connectedEnvironment
  final pulumi.Input<String?>? staticIp,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEnvironmentName': ?connectedEnvironmentName,
      'customDomainConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CustomDomainConfiguration,
            Map<String, dynamic>
          >(customDomainConfiguration, (value) => value.toMap()),
      'daprAIConnectionString': ?daprAIConnectionString,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'staticIp': ?staticIp,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedEnvironmentName: pulumi.decodeOptionalInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      customDomainConfiguration: pulumi.decodeOptionalObjectInput(
        map['customDomainConfiguration'],
        CustomDomainConfiguration.fromMap,
      ),
      daprAIConnectionString: pulumi.decodeOptionalInput(
        map['daprAIConnectionString'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticIp: pulumi.decodeOptionalInput(
        map['staticIp'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
