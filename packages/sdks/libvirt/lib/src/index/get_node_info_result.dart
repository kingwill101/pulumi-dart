// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNodeInfo.
class const GetNodeInfoResult({
  /// Number of CPU cores per socket.
  final double? cpuCoresPerSocket,

  /// Total number of logical CPU cores available on the host.
  final double? cpuCoresTotal,

  /// CPU model name (e.g., 'x86_64').
  final String? cpuModel,

  /// Number of CPU sockets on the host.
  final double? cpuSockets,

  /// Number of threads per CPU core (e.g., 2 for hyper-threading).
  final double? cpuThreadsPerCore,

  /// Internal identifier for this data source (hash of all values).
  final String? id,

  /// Total memory available on the host in kilobytes.
  final double? memoryTotalKb,

  /// Number of NUMA nodes on the host.
  final double? numaNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCoresPerSocket': ?cpuCoresPerSocket,
      'cpuCoresTotal': ?cpuCoresTotal,
      'cpuModel': ?cpuModel,
      'cpuSockets': ?cpuSockets,
      'cpuThreadsPerCore': ?cpuThreadsPerCore,
      'id': ?id,
      'memoryTotalKb': ?memoryTotalKb,
      'numaNodes': ?numaNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCoresPerSocket: pulumi.decodeOptional(
        map['cpuCoresPerSocket'],
        pulumi.decodeNumber,
      ),
      cpuCoresTotal: pulumi.decodeOptional(
        map['cpuCoresTotal'],
        pulumi.decodeNumber,
      ),
      cpuModel: pulumi.decodeOptional(map['cpuModel'], pulumi.decodeString),
      cpuSockets: pulumi.decodeOptional(map['cpuSockets'], pulumi.decodeNumber),
      cpuThreadsPerCore: pulumi.decodeOptional(
        map['cpuThreadsPerCore'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      memoryTotalKb: pulumi.decodeOptional(
        map['memoryTotalKb'],
        pulumi.decodeNumber,
      ),
      numaNodes: pulumi.decodeOptional(map['numaNodes'], pulumi.decodeNumber),
    );
  }
}
