// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_response.dart';
import 'health_error_response.dart';
import 'retention_volume_response.dart';
import 'version_details_response.dart';

/// Details of a Master Target Server.
class const MasterTargetServerResponse({
  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// The version of the scout component on the server.
  final pulumi.Input<String?>? agentVersion,

  /// Agent version details.
  final pulumi.Input<VersionDetailsResponse?>? agentVersionDetails,

  /// The list of data stores in the fabric.
  final pulumi.Input<List<DataStoreResponse>?>? dataStores,

  /// Disk count of the master target.
  final pulumi.Input<int?>? diskCount,

  /// Health errors.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The server Id.
  final pulumi.Input<String?>? id,

  /// The IP address of the server.
  final pulumi.Input<String?>? ipAddress,

  /// The last heartbeat received from the server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// MARS agent expiry date.
  final pulumi.Input<String?>? marsAgentExpiryDate,

  /// MARS agent version.
  final pulumi.Input<String?>? marsAgentVersion,

  /// Mars agent version details.
  final pulumi.Input<VersionDetailsResponse?>? marsAgentVersionDetails,

  /// The server name.
  final pulumi.Input<String?>? name,

  /// The OS type of the server.
  final pulumi.Input<String?>? osType,

  /// OS Version of the master target.
  final pulumi.Input<String?>? osVersion,

  /// The retention volumes of Master target Server.
  final pulumi.Input<List<RetentionVolumeResponse>?>? retentionVolumes,

  /// Validation errors.
  final pulumi.Input<List<HealthErrorResponse>?>? validationErrors,

  /// Version status.
  final pulumi.Input<String?>? versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentExpiryDate': ?agentExpiryDate,
      'agentVersion': ?agentVersion,
      'agentVersionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VersionDetailsResponse,
            Map<String, dynamic>
          >(agentVersionDetails, (value) => value.toMap()),
      'dataStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataStoreResponse>,
            List<Map<String, dynamic>>
          >(
            dataStores,
            (value) =>
                pulumi.Input.encodeList<
                  DataStoreResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskCount': ?diskCount,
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
      'id': ?id,
      'ipAddress': ?ipAddress,
      'lastHeartbeat': ?lastHeartbeat,
      'marsAgentExpiryDate': ?marsAgentExpiryDate,
      'marsAgentVersion': ?marsAgentVersion,
      'marsAgentVersionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VersionDetailsResponse,
            Map<String, dynamic>
          >(marsAgentVersionDetails, (value) => value.toMap()),
      'name': ?name,
      'osType': ?osType,
      'osVersion': ?osVersion,
      'retentionVolumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RetentionVolumeResponse>,
            List<Map<String, dynamic>>
          >(
            retentionVolumes,
            (value) =>
                pulumi.Input.encodeList<
                  RetentionVolumeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versionStatus': ?versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentExpiryDate: pulumi.decodeOptionalInput(
        map['agentExpiryDate'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      agentVersionDetails: pulumi.decodeOptionalObjectInput(
        map['agentVersionDetails'],
        VersionDetailsResponse.fromMap,
      ),
      dataStores: pulumi.decodeOptionalInput(
        map['dataStores'],
        (value) => pulumi.decodeObjectList(value, DataStoreResponse.fromMap),
      ),
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      marsAgentExpiryDate: pulumi.decodeOptionalInput(
        map['marsAgentExpiryDate'],
        pulumi.decodeString,
      ),
      marsAgentVersion: pulumi.decodeOptionalInput(
        map['marsAgentVersion'],
        pulumi.decodeString,
      ),
      marsAgentVersionDetails: pulumi.decodeOptionalObjectInput(
        map['marsAgentVersionDetails'],
        VersionDetailsResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      retentionVolumes: pulumi.decodeOptionalInput(
        map['retentionVolumes'],
        (value) =>
            pulumi.decodeObjectList(value, RetentionVolumeResponse.fromMap),
      ),
      validationErrors: pulumi.decodeOptionalInput(
        map['validationErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      versionStatus: pulumi.decodeOptionalInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
