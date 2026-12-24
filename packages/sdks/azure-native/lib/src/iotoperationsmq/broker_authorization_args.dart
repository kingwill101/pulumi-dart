// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_config.dart';
import 'extended_location_property.dart';

/// {@template pulumi_iotoperationsmq_broker_authorization_args_doc}
/// The set of arguments for BrokerAuthorization.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_broker_authorization_args_doc}
class const BrokerAuthorizationArgs({
  /// Name of MQ broker/authorization resource
  final pulumi.Input<String?>? authorizationName,

  /// The list of authorization policies supported by the Authorization Resource.
  required final pulumi.Input<AuthorizationConfig> authorizationPolicies,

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
      'authorizationName': ?authorizationName,
      'authorizationPolicies':
          pulumi.Input.mapInputValue<AuthorizationConfig, Map<String, dynamic>>(
            authorizationPolicies,
            (value) => value.toMap(),
          ),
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
      authorizationName: pulumi.decodeOptionalInput(
        map['authorizationName'],
        pulumi.decodeString,
      ),
      authorizationPolicies: pulumi.decodeObjectInput(
        map['authorizationPolicies'],
        AuthorizationConfig.fromMap,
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
