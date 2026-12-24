// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

/// Reprotect agent details.
class const ReprotectAgentDetailsResponse({
  /// The list of accessible datastores fetched from discovery.
  required final pulumi.Input<List<String>> accessibleDatastores,

  /// The reprotect agent Bios Id.
  required final pulumi.Input<String> biosId,

  /// The fabric object Id.
  required final pulumi.Input<String> fabricObjectId,

  /// The reprotect agent Fqdn.
  required final pulumi.Input<String> fqdn,

  /// The health of the reprotect agent.
  required final pulumi.Input<String> health,

  /// The health errors.
  required final pulumi.Input<List<HealthErrorResponse>> healthErrors,

  /// The reprotect agent Id.
  required final pulumi.Input<String> id,

  /// The last time when SDS information discovered in SRS.
  required final pulumi.Input<String> lastDiscoveryInUtc,

  /// The last heartbeat received from the reprotect agent.
  required final pulumi.Input<String> lastHeartbeatUtc,

  /// The reprotect agent name.
  required final pulumi.Input<String> name,

  /// The protected item count.
  required final pulumi.Input<int> protectedItemCount,

  /// The Vcenter Id.
  required final pulumi.Input<String> vcenterId,

  /// The version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessibleDatastores': accessibleDatastores,
      'biosId': biosId,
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
      'lastDiscoveryInUtc': lastDiscoveryInUtc,
      'lastHeartbeatUtc': lastHeartbeatUtc,
      'name': name,
      'protectedItemCount': protectedItemCount,
      'vcenterId': vcenterId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibleDatastores: pulumi.decodeInput(
        map['accessibleDatastores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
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
      lastDiscoveryInUtc: pulumi.decodeInput(
        map['lastDiscoveryInUtc'],
        pulumi.decodeString,
      ),
      lastHeartbeatUtc: pulumi.decodeInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectedItemCount: pulumi.decodeInput(
        map['protectedItemCount'],
        pulumi.decodeInt,
      ),
      vcenterId: pulumi.decodeInput(map['vcenterId'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
