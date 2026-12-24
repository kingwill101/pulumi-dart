// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_details_response.dart';
import 'initial_replication_details_response.dart';
import 'vmnic_details_response.dart';

/// Hyper V replica provider specific settings base class.
class const HyperVReplicaBaseReplicationDetailsResponse({
  /// Initial replication details.
  final pulumi.Input<InitialReplicationDetailsResponse?>?
  initialReplicationDetails,

  /// Gets the Instance type.
  /// Expected value is 'HyperVReplicaBaseReplicationDetails'.
  required final pulumi.Input<String> instanceType,

  /// The Last replication time.
  final pulumi.Input<String?>? lastReplicatedTime,

  /// VM disk details.
  final pulumi.Input<List<DiskDetailsResponse>?>? vMDiskDetails,

  /// The virtual machine Id.
  final pulumi.Input<String?>? vmId,

  /// The PE Network details.
  final pulumi.Input<List<VMNicDetailsResponse>?>? vmNics,

  /// The protection state for the vm.
  final pulumi.Input<String?>? vmProtectionState,

  /// The protection state description for the vm.
  final pulumi.Input<String?>? vmProtectionStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialReplicationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InitialReplicationDetailsResponse,
            Map<String, dynamic>
          >(initialReplicationDetails, (value) => value.toMap()),
      'instanceType': instanceType,
      'lastReplicatedTime': ?lastReplicatedTime,
      'vMDiskDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vMDiskDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmId': ?vmId,
      'vmNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMNicDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            vmNics,
            (value) =>
                pulumi.Input.encodeList<
                  VMNicDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmProtectionState': ?vmProtectionState,
      'vmProtectionStateDescription': ?vmProtectionStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialReplicationDetails: pulumi.decodeOptionalObjectInput(
        map['initialReplicationDetails'],
        InitialReplicationDetailsResponse.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lastReplicatedTime: pulumi.decodeOptionalInput(
        map['lastReplicatedTime'],
        pulumi.decodeString,
      ),
      vMDiskDetails: pulumi.decodeOptionalInput(
        map['vMDiskDetails'],
        (value) => pulumi.decodeObjectList(value, DiskDetailsResponse.fromMap),
      ),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
      vmNics: pulumi.decodeOptionalInput(
        map['vmNics'],
        (value) => pulumi.decodeObjectList(value, VMNicDetailsResponse.fromMap),
      ),
      vmProtectionState: pulumi.decodeOptionalInput(
        map['vmProtectionState'],
        pulumi.decodeString,
      ),
      vmProtectionStateDescription: pulumi.decodeOptionalInput(
        map['vmProtectionStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
