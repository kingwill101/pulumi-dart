// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MasterProfile represents a master profile.
class const MasterProfileResponse({
  /// The resource ID of an associated DiskEncryptionSet, if applicable.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// Whether master virtual machines are encrypted at host.
  final pulumi.Input<String?>? encryptionAtHost,

  /// The Azure resource ID of the master subnet.
  final pulumi.Input<String?>? subnetId,

  /// The size of the master VMs.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'encryptionAtHost': ?encryptionAtHost,
      'subnetId': ?subnetId,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      encryptionAtHost: pulumi.decodeOptionalInput(
        map['encryptionAtHost'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
