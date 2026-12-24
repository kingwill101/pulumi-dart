// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

/// Process server details.
class const ProcessServerDetailsResponse({
  /// The available memory.
  required final pulumi.Input<double> availableMemoryInBytes,

  /// The available disk space.
  required final pulumi.Input<double> availableSpaceInBytes,

  /// The process server Bios Id.
  required final pulumi.Input<String> biosId,

  /// The disk usage status.
  required final pulumi.Input<String> diskUsageStatus,

  /// The fabric object Id.
  required final pulumi.Input<String> fabricObjectId,

  /// The process server Fqdn.
  required final pulumi.Input<String> fqdn,

  /// The free disk space percentage.
  required final pulumi.Input<double> freeSpacePercentage,

  /// The health of the process server.
  required final pulumi.Input<String> health,

  /// The health errors.
  required final pulumi.Input<List<HealthErrorResponse>> healthErrors,

  /// The historic health of the process server based on the health in last 24 hours.
  required final pulumi.Input<String> historicHealth,

  /// The process server Id.
  required final pulumi.Input<String> id,

  /// The list of IP addresses for communicating with the RCM component.
  required final pulumi.Input<List<String>> ipAddresses,

  /// The last heartbeat received from the process server.
  required final pulumi.Input<String> lastHeartbeatUtc,

  /// The memory usage percentage.
  required final pulumi.Input<double> memoryUsagePercentage,

  /// The memory usage status.
  required final pulumi.Input<String> memoryUsageStatus,

  /// The process server name.
  required final pulumi.Input<String> name,

  /// The processor usage percentage.
  required final pulumi.Input<double> processorUsagePercentage,

  /// The processor usage status.
  required final pulumi.Input<String> processorUsageStatus,

  /// The protected item count.
  required final pulumi.Input<int> protectedItemCount,

  /// The system load.
  required final pulumi.Input<double> systemLoad,

  /// The system load status.
  required final pulumi.Input<String> systemLoadStatus,

  /// The throughput in bytes.
  required final pulumi.Input<double> throughputInBytes,

  /// The throughput status.
  required final pulumi.Input<String> throughputStatus,

  /// The uploading pending data in bytes.
  required final pulumi.Input<double> throughputUploadPendingDataInBytes,

  /// The total memory.
  required final pulumi.Input<double> totalMemoryInBytes,

  /// The total disk space.
  required final pulumi.Input<double> totalSpaceInBytes,

  /// The used memory.
  required final pulumi.Input<double> usedMemoryInBytes,

  /// The used disk space.
  required final pulumi.Input<double> usedSpaceInBytes,

  /// The version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableMemoryInBytes': availableMemoryInBytes,
      'availableSpaceInBytes': availableSpaceInBytes,
      'biosId': biosId,
      'diskUsageStatus': diskUsageStatus,
      'fabricObjectId': fabricObjectId,
      'fqdn': fqdn,
      'freeSpacePercentage': freeSpacePercentage,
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
      'historicHealth': historicHealth,
      'id': id,
      'ipAddresses': ipAddresses,
      'lastHeartbeatUtc': lastHeartbeatUtc,
      'memoryUsagePercentage': memoryUsagePercentage,
      'memoryUsageStatus': memoryUsageStatus,
      'name': name,
      'processorUsagePercentage': processorUsagePercentage,
      'processorUsageStatus': processorUsageStatus,
      'protectedItemCount': protectedItemCount,
      'systemLoad': systemLoad,
      'systemLoadStatus': systemLoadStatus,
      'throughputInBytes': throughputInBytes,
      'throughputStatus': throughputStatus,
      'throughputUploadPendingDataInBytes': throughputUploadPendingDataInBytes,
      'totalMemoryInBytes': totalMemoryInBytes,
      'totalSpaceInBytes': totalSpaceInBytes,
      'usedMemoryInBytes': usedMemoryInBytes,
      'usedSpaceInBytes': usedSpaceInBytes,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableMemoryInBytes: pulumi.decodeInput(
        map['availableMemoryInBytes'],
        pulumi.decodeNumber,
      ),
      availableSpaceInBytes: pulumi.decodeInput(
        map['availableSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
      diskUsageStatus: pulumi.decodeInput(
        map['diskUsageStatus'],
        pulumi.decodeString,
      ),
      fabricObjectId: pulumi.decodeInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      freeSpacePercentage: pulumi.decodeInput(
        map['freeSpacePercentage'],
        pulumi.decodeNumber,
      ),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      historicHealth: pulumi.decodeInput(
        map['historicHealth'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastHeartbeatUtc: pulumi.decodeInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      memoryUsagePercentage: pulumi.decodeInput(
        map['memoryUsagePercentage'],
        pulumi.decodeNumber,
      ),
      memoryUsageStatus: pulumi.decodeInput(
        map['memoryUsageStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      processorUsagePercentage: pulumi.decodeInput(
        map['processorUsagePercentage'],
        pulumi.decodeNumber,
      ),
      processorUsageStatus: pulumi.decodeInput(
        map['processorUsageStatus'],
        pulumi.decodeString,
      ),
      protectedItemCount: pulumi.decodeInput(
        map['protectedItemCount'],
        pulumi.decodeInt,
      ),
      systemLoad: pulumi.decodeInput(map['systemLoad'], pulumi.decodeNumber),
      systemLoadStatus: pulumi.decodeInput(
        map['systemLoadStatus'],
        pulumi.decodeString,
      ),
      throughputInBytes: pulumi.decodeInput(
        map['throughputInBytes'],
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
      totalMemoryInBytes: pulumi.decodeInput(
        map['totalMemoryInBytes'],
        pulumi.decodeNumber,
      ),
      totalSpaceInBytes: pulumi.decodeInput(
        map['totalSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      usedMemoryInBytes: pulumi.decodeInput(
        map['usedMemoryInBytes'],
        pulumi.decodeNumber,
      ),
      usedSpaceInBytes: pulumi.decodeInput(
        map['usedSpaceInBytes'],
        pulumi.decodeNumber,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
