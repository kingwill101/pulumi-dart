// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authorization_properties.dart';
import 'extended_location.dart';

/// {@template pulumi_iotoperations_broker_authorization_args_doc}
/// The set of arguments for BrokerAuthorization.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_broker_authorization_args_doc}
class const BrokerAuthorizationArgs({
  /// Name of Instance broker authorization resource
  final pulumi.Input<String?>? authorizationName,

  /// Name of broker.
  required final pulumi.Input<String> brokerName,

  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<BrokerAuthorizationProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationName': ?authorizationName,
      'brokerName': brokerName,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'instanceName': instanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthorizationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationName: pulumi.decodeOptionalInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BrokerAuthorizationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
