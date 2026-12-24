// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

/// RCM proxy details.
class const RcmProxyDetailsResponse({
  /// The RCM proxy Bios Id.
  required final pulumi.Input<String> biosId,

  /// The client authentication type.
  required final pulumi.Input<String> clientAuthenticationType,

  /// The fabric object Id.
  required final pulumi.Input<String> fabricObjectId,

  /// The RCM proxy Fqdn.
  required final pulumi.Input<String> fqdn,

  /// The health of the RCM proxy.
  required final pulumi.Input<String> health,

  /// The health errors.
  required final pulumi.Input<List<HealthErrorResponse>> healthErrors,

  /// The RCM proxy Id.
  required final pulumi.Input<String> id,

  /// The last heartbeat received from the RCM proxy.
  required final pulumi.Input<String> lastHeartbeatUtc,

  /// The RCM proxy name.
  required final pulumi.Input<String> name,

  /// The version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biosId': biosId,
      'clientAuthenticationType': clientAuthenticationType,
      'fabricObjectId': fabricObjectId,
      'fqdn': fqdn,
      'health': health,
      'healthErrors':
          pulumi.Input.mapInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'lastHeartbeatUtc': lastHeartbeatUtc,
      'name': name,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
      clientAuthenticationType: pulumi.decodeInput(
        map['clientAuthenticationType'],
        pulumi.decodeString,
      ),
      fabricObjectId: pulumi.decodeInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastHeartbeatUtc: pulumi.decodeInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
