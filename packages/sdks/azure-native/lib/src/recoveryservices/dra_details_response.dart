// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

/// DRA details.
class const DraDetailsResponse({
  /// The DRA Bios Id.
  required final pulumi.Input<String> biosId,

  /// The count of protected items which are protected in forward direction.
  required final pulumi.Input<int> forwardProtectedItemCount,

  /// The health.
  required final pulumi.Input<String> health,

  /// The health errors.
  required final pulumi.Input<List<HealthErrorResponse>> healthErrors,

  /// The DRA Id.
  required final pulumi.Input<String> id,

  /// The last heartbeat received from the DRA.
  required final pulumi.Input<String> lastHeartbeatUtc,

  /// The DRA name.
  required final pulumi.Input<String> name,

  /// The count of protected items which are protected in reverse direction.
  required final pulumi.Input<int> reverseProtectedItemCount,

  /// The version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biosId': biosId,
      'forwardProtectedItemCount': forwardProtectedItemCount,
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
      'reverseProtectedItemCount': reverseProtectedItemCount,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
      forwardProtectedItemCount: pulumi.decodeInput(
        map['forwardProtectedItemCount'],
        pulumi.decodeInt,
      ),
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
      reverseProtectedItemCount: pulumi.decodeInput(
        map['reverseProtectedItemCount'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
