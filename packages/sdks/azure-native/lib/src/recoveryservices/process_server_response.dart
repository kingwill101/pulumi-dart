// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';
import 'mobility_service_update_response.dart';
import 'version_details_response.dart';

/// Details of the Process Server.
class const ProcessServerResponse({
  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// The version of the scout component on the server.
  final pulumi.Input<String?>? agentVersion,

  /// The agent version details.
  final pulumi.Input<VersionDetailsResponse?>? agentVersionDetails,

  /// The available memory.
  final pulumi.Input<double?>? availableMemoryInBytes,

  /// The available space.
  final pulumi.Input<double?>? availableSpaceInBytes,

  /// The percentage of the CPU load.
  final pulumi.Input<String?>? cpuLoad,

  /// The CPU load status.
  final pulumi.Input<String?>? cpuLoadStatus,

  /// The Process Server's friendly name.
  final pulumi.Input<String?>? friendlyName,

  /// The health of Process Server.
  required final pulumi.Input<String> health,

  /// Health errors.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrors,

  /// The agent generated Id.
  final pulumi.Input<String?>? hostId,

  /// The Process Server Id.
  final pulumi.Input<String?>? id,

  /// The IP address of the server.
  final pulumi.Input<String?>? ipAddress,

  /// The last heartbeat received from the server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The servers configured with this PS.
  final pulumi.Input<String?>? machineCount,

  /// The MARS communication status.
  required final pulumi.Input<String> marsCommunicationStatus,

  /// The MARS registration status.
  required final pulumi.Input<String> marsRegistrationStatus,

  /// The memory usage status.
  final pulumi.Input<String?>? memoryUsageStatus,

  /// The list of the mobility service updates available on the Process Server.
  final pulumi.Input<List<MobilityServiceUpdateResponse>?>?
  mobilityServiceUpdates,

  /// The OS type of the server.
  final pulumi.Input<String?>? osType,

  /// OS Version of the process server. Note: This will get populated if user has CS version greater than 9.12.0.0.
  final pulumi.Input<String?>? osVersion,

  /// The PS service status.
  final pulumi.Input<String?>? psServiceStatus,

  /// The process server stats refresh time.
  required final pulumi.Input<String> psStatsRefreshTime,

  /// The number of replication pairs configured in this PS.
  final pulumi.Input<String?>? replicationPairCount,

  /// The space usage status.
  final pulumi.Input<String?>? spaceUsageStatus,

  /// The PS SSL cert expiry date.
  final pulumi.Input<String?>? sslCertExpiryDate,

  /// CS SSL cert expiry date.
  final pulumi.Input<int?>? sslCertExpiryRemainingDays,

  /// The percentage of the system load.
  final pulumi.Input<String?>? systemLoad,

  /// The system load status.
  final pulumi.Input<String?>? systemLoadStatus,

  /// The throughput in bytes.
  required final pulumi.Input<double> throughputInBytes,

  /// The throughput in MBps.
  required final pulumi.Input<double> throughputInMBps,

  /// The throughput status.
  required final pulumi.Input<String> throughputStatus,

  /// The uploading pending data in bytes.
  required final pulumi.Input<double> throughputUploadPendingDataInBytes,

  /// The total memory.
  final pulumi.Input<double?>? totalMemoryInBytes,

  /// The total space.
  final pulumi.Input<double?>? totalSpaceInBytes,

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
      'availableMemoryInBytes': ?availableMemoryInBytes,
      'availableSpaceInBytes': ?availableSpaceInBytes,
      'cpuLoad': ?cpuLoad,
      'cpuLoadStatus': ?cpuLoadStatus,
      'friendlyName': ?friendlyName,
      'health': health,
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
      'hostId': ?hostId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'lastHeartbeat': ?lastHeartbeat,
      'machineCount': ?machineCount,
      'marsCommunicationStatus': marsCommunicationStatus,
      'marsRegistrationStatus': marsRegistrationStatus,
      'memoryUsageStatus': ?memoryUsageStatus,
      'mobilityServiceUpdates':
          ?pulumi.Input.mapOptionalInputValue<
            List<MobilityServiceUpdateResponse>,
            List<Map<String, dynamic>>
          >(
            mobilityServiceUpdates,
            (value) =>
                pulumi.Input.encodeList<
                  MobilityServiceUpdateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osType': ?osType,
      'osVersion': ?osVersion,
      'psServiceStatus': ?psServiceStatus,
      'psStatsRefreshTime': psStatsRefreshTime,
      'replicationPairCount': ?replicationPairCount,
      'spaceUsageStatus': ?spaceUsageStatus,
      'sslCertExpiryDate': ?sslCertExpiryDate,
      'sslCertExpiryRemainingDays': ?sslCertExpiryRemainingDays,
      'systemLoad': ?systemLoad,
      'systemLoadStatus': ?systemLoadStatus,
      'throughputInBytes': throughputInBytes,
      'throughputInMBps': throughputInMBps,
      'throughputStatus': throughputStatus,
      'throughputUploadPendingDataInBytes': throughputUploadPendingDataInBytes,
      'totalMemoryInBytes': ?totalMemoryInBytes,
      'totalSpaceInBytes': ?totalSpaceInBytes,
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
      availableMemoryInBytes: pulumi.decodeOptionalInput(
        map['availableMemoryInBytes'],
        pulumi.decodeNumber,
      ),
      availableSpaceInBytes: pulumi.decodeOptionalInput(
        map['availableSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      cpuLoad: pulumi.decodeOptionalInput(map['cpuLoad'], pulumi.decodeString),
      cpuLoadStatus: pulumi.decodeOptionalInput(
        map['cpuLoadStatus'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthErrors: pulumi.decodeOptionalInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      lastHeartbeat: pulumi.decodeOptionalInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      machineCount: pulumi.decodeOptionalInput(
        map['machineCount'],
        pulumi.decodeString,
      ),
      marsCommunicationStatus: pulumi.decodeInput(
        map['marsCommunicationStatus'],
        pulumi.decodeString,
      ),
      marsRegistrationStatus: pulumi.decodeInput(
        map['marsRegistrationStatus'],
        pulumi.decodeString,
      ),
      memoryUsageStatus: pulumi.decodeOptionalInput(
        map['memoryUsageStatus'],
        pulumi.decodeString,
      ),
      mobilityServiceUpdates: pulumi.decodeOptionalInput(
        map['mobilityServiceUpdates'],
        (value) => pulumi.decodeObjectList(
          value,
          MobilityServiceUpdateResponse.fromMap,
        ),
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      psServiceStatus: pulumi.decodeOptionalInput(
        map['psServiceStatus'],
        pulumi.decodeString,
      ),
      psStatsRefreshTime: pulumi.decodeInput(
        map['psStatsRefreshTime'],
        pulumi.decodeString,
      ),
      replicationPairCount: pulumi.decodeOptionalInput(
        map['replicationPairCount'],
        pulumi.decodeString,
      ),
      spaceUsageStatus: pulumi.decodeOptionalInput(
        map['spaceUsageStatus'],
        pulumi.decodeString,
      ),
      sslCertExpiryDate: pulumi.decodeOptionalInput(
        map['sslCertExpiryDate'],
        pulumi.decodeString,
      ),
      sslCertExpiryRemainingDays: pulumi.decodeOptionalInput(
        map['sslCertExpiryRemainingDays'],
        pulumi.decodeInt,
      ),
      systemLoad: pulumi.decodeOptionalInput(
        map['systemLoad'],
        pulumi.decodeString,
      ),
      systemLoadStatus: pulumi.decodeOptionalInput(
        map['systemLoadStatus'],
        pulumi.decodeString,
      ),
      throughputInBytes: pulumi.decodeInput(
        map['throughputInBytes'],
        pulumi.decodeNumber,
      ),
      throughputInMBps: pulumi.decodeInput(
        map['throughputInMBps'],
        pulumi.decodeNumber,
      ),
      throughputStatus: pulumi.decodeInput(
        map['throughputStatus'],
        pulumi.decodeString,
      ),
      throughputUploadPendingDataInBytes: pulumi.decodeInput(
        map['throughputUploadPendingDataInBytes'],
        pulumi.decodeNumber,
      ),
      totalMemoryInBytes: pulumi.decodeOptionalInput(
        map['totalMemoryInBytes'],
        pulumi.decodeNumber,
      ),
      totalSpaceInBytes: pulumi.decodeOptionalInput(
        map['totalSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      versionStatus: pulumi.decodeOptionalInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
