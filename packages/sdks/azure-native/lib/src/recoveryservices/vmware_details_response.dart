// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_fabric_switch_provider_blocking_error_details_response.dart';
import 'master_target_server_response.dart';
import 'process_server_response.dart';
import 'run_as_account_response.dart';
import 'version_details_response.dart';

/// Store the fabric details specific to the VMware fabric.
class const VMwareDetailsResponse({
  /// The number of source and target servers configured to talk to this CS.
  final pulumi.Input<String?>? agentCount,

  /// Agent expiry date.
  final pulumi.Input<String?>? agentExpiryDate,

  /// The agent Version.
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

  /// The CS service status.
  final pulumi.Input<String?>? csServiceStatus,

  /// The database server load.
  final pulumi.Input<String?>? databaseServerLoad,

  /// The database server load status.
  final pulumi.Input<String?>? databaseServerLoadStatus,

  /// The host name.
  final pulumi.Input<String?>? hostName,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'VMware'.
  required final pulumi.Input<String> instanceType,

  /// The IP address.
  final pulumi.Input<String?>? ipAddress,

  /// The last heartbeat received from CS server.
  final pulumi.Input<String?>? lastHeartbeat,

  /// The list of Master Target servers associated with the fabric.
  final pulumi.Input<List<MasterTargetServerResponse>?>? masterTargetServers,

  /// The memory usage status.
  final pulumi.Input<String?>? memoryUsageStatus,

  /// The number of process servers.
  final pulumi.Input<String?>? processServerCount,

  /// The list of Process Servers associated with the fabric.
  final pulumi.Input<List<ProcessServerResponse>?>? processServers,

  /// The number of protected servers.
  final pulumi.Input<String?>? protectedServers,

  /// PS template version.
  final pulumi.Input<String?>? psTemplateVersion,

  /// The number of replication pairs configured in this CS.
  final pulumi.Input<String?>? replicationPairCount,

  /// The list of run as accounts created on the server.
  final pulumi.Input<List<RunAsAccountResponse>?>? runAsAccounts,

  /// The space usage status.
  final pulumi.Input<String?>? spaceUsageStatus,

  /// CS SSL cert expiry date.
  final pulumi.Input<String?>? sslCertExpiryDate,

  /// CS SSL cert expiry date.
  final pulumi.Input<int?>? sslCertExpiryRemainingDays,

  /// The switch provider blocking error information.
  final pulumi.Input<
    List<InMageFabricSwitchProviderBlockingErrorDetailsResponse>?
  >?
  switchProviderBlockingErrorDetails,

  /// The percentage of the system load.
  final pulumi.Input<String?>? systemLoad,

  /// The system load status.
  final pulumi.Input<String?>? systemLoadStatus,

  /// The total memory.
  final pulumi.Input<double?>? totalMemoryInBytes,

  /// The total space.
  final pulumi.Input<double?>? totalSpaceInBytes,

  /// Version status.
  final pulumi.Input<String?>? versionStatus,

  /// The web load.
  final pulumi.Input<String?>? webLoad,

  /// The web load status.
  final pulumi.Input<String?>? webLoadStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCount': ?agentCount,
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
      'csServiceStatus': ?csServiceStatus,
      'databaseServerLoad': ?databaseServerLoad,
      'databaseServerLoadStatus': ?databaseServerLoadStatus,
      'hostName': ?hostName,
      'instanceType': instanceType,
      'ipAddress': ?ipAddress,
      'lastHeartbeat': ?lastHeartbeat,
      'masterTargetServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MasterTargetServerResponse>,
            List<Map<String, dynamic>>
          >(
            masterTargetServers,
            (value) =>
                pulumi.Input.encodeList<
                  MasterTargetServerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryUsageStatus': ?memoryUsageStatus,
      'processServerCount': ?processServerCount,
      'processServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProcessServerResponse>,
            List<Map<String, dynamic>>
          >(
            processServers,
            (value) =>
                pulumi.Input.encodeList<
                  ProcessServerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedServers': ?protectedServers,
      'psTemplateVersion': ?psTemplateVersion,
      'replicationPairCount': ?replicationPairCount,
      'runAsAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunAsAccountResponse>,
            List<Map<String, dynamic>>
          >(
            runAsAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  RunAsAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spaceUsageStatus': ?spaceUsageStatus,
      'sslCertExpiryDate': ?sslCertExpiryDate,
      'sslCertExpiryRemainingDays': ?sslCertExpiryRemainingDays,
      'switchProviderBlockingErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<InMageFabricSwitchProviderBlockingErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            switchProviderBlockingErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  InMageFabricSwitchProviderBlockingErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemLoad': ?systemLoad,
      'systemLoadStatus': ?systemLoadStatus,
      'totalMemoryInBytes': ?totalMemoryInBytes,
      'totalSpaceInBytes': ?totalSpaceInBytes,
      'versionStatus': ?versionStatus,
      'webLoad': ?webLoad,
      'webLoadStatus': ?webLoadStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCount: pulumi.decodeOptionalInput(
        map['agentCount'],
        pulumi.decodeString,
      ),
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
      csServiceStatus: pulumi.decodeOptionalInput(
        map['csServiceStatus'],
        pulumi.decodeString,
      ),
      databaseServerLoad: pulumi.decodeOptionalInput(
        map['databaseServerLoad'],
        pulumi.decodeString,
      ),
      databaseServerLoadStatus: pulumi.decodeOptionalInput(
        map['databaseServerLoadStatus'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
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
      masterTargetServers: pulumi.decodeOptionalInput(
        map['masterTargetServers'],
        (value) =>
            pulumi.decodeObjectList(value, MasterTargetServerResponse.fromMap),
      ),
      memoryUsageStatus: pulumi.decodeOptionalInput(
        map['memoryUsageStatus'],
        pulumi.decodeString,
      ),
      processServerCount: pulumi.decodeOptionalInput(
        map['processServerCount'],
        pulumi.decodeString,
      ),
      processServers: pulumi.decodeOptionalInput(
        map['processServers'],
        (value) =>
            pulumi.decodeObjectList(value, ProcessServerResponse.fromMap),
      ),
      protectedServers: pulumi.decodeOptionalInput(
        map['protectedServers'],
        pulumi.decodeString,
      ),
      psTemplateVersion: pulumi.decodeOptionalInput(
        map['psTemplateVersion'],
        pulumi.decodeString,
      ),
      replicationPairCount: pulumi.decodeOptionalInput(
        map['replicationPairCount'],
        pulumi.decodeString,
      ),
      runAsAccounts: pulumi.decodeOptionalInput(
        map['runAsAccounts'],
        (value) => pulumi.decodeObjectList(value, RunAsAccountResponse.fromMap),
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
      switchProviderBlockingErrorDetails: pulumi.decodeOptionalInput(
        map['switchProviderBlockingErrorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          InMageFabricSwitchProviderBlockingErrorDetailsResponse.fromMap,
        ),
      ),
      systemLoad: pulumi.decodeOptionalInput(
        map['systemLoad'],
        pulumi.decodeString,
      ),
      systemLoadStatus: pulumi.decodeOptionalInput(
        map['systemLoadStatus'],
        pulumi.decodeString,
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
      webLoad: pulumi.decodeOptionalInput(map['webLoad'], pulumi.decodeString),
      webLoadStatus: pulumi.decodeOptionalInput(
        map['webLoadStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
