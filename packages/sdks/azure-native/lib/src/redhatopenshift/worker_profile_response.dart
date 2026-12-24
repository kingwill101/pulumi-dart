// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkerProfile represents a worker profile.
class const WorkerProfileResponse({
  /// The number of worker VMs.
  final pulumi.Input<int?>? count,

  /// The resource ID of an associated DiskEncryptionSet, if applicable.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk size of the worker VMs.
  final pulumi.Input<int?>? diskSizeGB,

  /// Whether master virtual machines are encrypted at host.
  final pulumi.Input<String?>? encryptionAtHost,

  /// The worker profile name.
  final pulumi.Input<String?>? name,

  /// The Azure resource ID of the worker subnet.
  final pulumi.Input<String?>? subnetId,

  /// The size of the worker VMs.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskSizeGB': ?diskSizeGB,
      'encryptionAtHost': ?encryptionAtHost,
      'name': ?name,
      'subnetId': ?subnetId,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      encryptionAtHost: pulumi.decodeOptionalInput(
        map['encryptionAtHost'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
