// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relaytype.dart';

/// {@template pulumi_relay_wcfrelay_args_doc}
/// The set of arguments for WCFRelay.
/// {@endtemplate}
/// {@macro pulumi_relay_wcfrelay_args_doc}
class const WCFRelayArgs({
  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The relay name.
  final pulumi.Input<String?>? relayName,

  /// WCF relay type.
  final pulumi.Input<Relaytype?>? relayType,

  /// Returns true if client authorization is needed for this relay; otherwise, false.
  final pulumi.Input<bool?>? requiresClientAuthorization,

  /// Returns true if transport security is needed for this relay; otherwise, false.
  final pulumi.Input<bool?>? requiresTransportSecurity,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The usermetadata is a placeholder to store user-defined string data for the WCF Relay endpoint. For example, it can be used to store descriptive data, such as list of teams and their contact information. Also, user-defined configuration settings can be stored.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'relayName': ?relayName,
      'relayType': ?pulumi.Input.mapOptionalInputValue<Relaytype, String>(
        relayType,
        (value) => value.wireValue,
      ),
      'requiresClientAuthorization': ?requiresClientAuthorization,
      'requiresTransportSecurity': ?requiresTransportSecurity,
      'resourceGroupName': resourceGroupName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      relayName: pulumi.decodeOptionalInput(
        map['relayName'],
        pulumi.decodeString,
      ),
      relayType: pulumi.decodeEnumOptionalInput(
        map['relayType'],
        Relaytype.fromValue,
      ),
      requiresClientAuthorization: pulumi.decodeOptionalInput(
        map['requiresClientAuthorization'],
        pulumi.decodeBool,
      ),
      requiresTransportSecurity: pulumi.decodeOptionalInput(
        map['requiresTransportSecurity'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
