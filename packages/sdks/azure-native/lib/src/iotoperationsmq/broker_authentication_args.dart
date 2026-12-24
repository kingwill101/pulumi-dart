// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_methods.dart';
import 'extended_location_property.dart';

/// {@template pulumi_iotoperationsmq_broker_authentication_args_doc}
/// The set of arguments for BrokerAuthentication.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_broker_authentication_args_doc}
class const BrokerAuthenticationArgs({
  /// The list of authentication methods supported by the Authentication Resource. For each array element, NOTE - Enum only authenticator type supported.
  required final pulumi.Input<List<BrokerAuthenticatorMethods>>
  authenticationMethods,

  /// Name of MQ broker/authentication resource
  final pulumi.Input<String?>? authenticationName,

  /// Name of MQ broker resource
  required final pulumi.Input<String> brokerName,

  /// Extended Location
  required final pulumi.Input<ExtendedLocationProperty> extendedLocation,

  /// The array of listener Resources it supports.
  required final pulumi.Input<List<String>> listenerRef,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethods':
          pulumi.Input.mapInputValue<
            List<BrokerAuthenticatorMethods>,
            List<Map<String, dynamic>>
          >(
            authenticationMethods,
            (value) =>
                pulumi.Input.encodeList<
                  BrokerAuthenticatorMethods,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authenticationName': ?authenticationName,
      'brokerName': brokerName,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'listenerRef': listenerRef,
      'location': ?location,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethods: pulumi.decodeInput(
        map['authenticationMethods'],
        (value) =>
            pulumi.decodeObjectList(value, BrokerAuthenticatorMethods.fromMap),
      ),
      authenticationName: pulumi.decodeOptionalInput(
        map['authenticationName'],
        pulumi.decodeString,
      ),
      brokerName: pulumi.decodeInput(map['brokerName'], pulumi.decodeString),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      listenerRef: pulumi.decodeInput(
        map['listenerRef'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
