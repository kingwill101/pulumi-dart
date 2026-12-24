// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

/// vCenter properties.
class const VCenterPropertiesResponse({
  /// The VCenter discovery status.
  final pulumi.Input<String?>? discoveryStatus,

  /// The ARM resource name of the fabric containing this VCenter.
  final pulumi.Input<String?>? fabricArmResourceName,

  /// Friendly name of the vCenter.
  final pulumi.Input<String?>? friendlyName,

  /// The health errors for this VCenter.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The infrastructure Id of vCenter.
  final pulumi.Input<String?>? infrastructureId,

  /// VCenter internal ID.
  final pulumi.Input<String?>? internalId,

  /// The IP address of the vCenter.
  final pulumi.Input<String?>? ipAddress,

  /// The time when the last heartbeat was received by vCenter.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The port number for discovery.
  final pulumi.Input<String?>? port,

  /// The process server Id.
  final pulumi.Input<String?>? processServerId,

  /// The account Id which has privileges to discover the vCenter.
  final pulumi.Input<String?>? runAsAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryStatus': ?discoveryStatus,
      'fabricArmResourceName': ?fabricArmResourceName,
      'friendlyName': ?friendlyName,
      'healthErrors':
          ?pulumi.Input.mapOptionalInputValue<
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
      'infrastructureId': ?infrastructureId,
      'internalId': ?internalId,
      'ipAddress': ?ipAddress,
      'lastHeartbeat': ?lastHeartbeat,
      'port': ?port,
      'processServerId': ?processServerId,
      'runAsAccountId': ?runAsAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryStatus: pulumi.decodeOptionalInput(
        map['discoveryStatus'],
        pulumi.decodeString,
      ),
      fabricArmResourceName: pulumi.decodeOptionalInput(
        map['fabricArmResourceName'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      infrastructureId: pulumi.decodeOptionalInput(
        map['infrastructureId'],
        pulumi.decodeString,
      ),
      internalId: pulumi.decodeOptionalInput(
        map['internalId'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      processServerId: pulumi.decodeOptionalInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
