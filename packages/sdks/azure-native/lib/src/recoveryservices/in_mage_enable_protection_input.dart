// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_disk_exclusion_input.dart';

/// VMware Azure specific enable protection input.
class const InMageEnableProtectionInput({
  /// The target datastore name.
  final pulumi.Input<String?>? datastoreName,

  /// The enable disk exclusion input.
  final pulumi.Input<InMageDiskExclusionInput?>? diskExclusionInput,

  /// The disks to include list.
  final pulumi.Input<List<String>?>? disksToInclude,

  /// The class type.
  /// Expected value is 'InMage'.
  required final pulumi.Input<String> instanceType,

  /// The Master Target Id.
  required final pulumi.Input<String> masterTargetId,

  /// The multi VM group Id.
  required final pulumi.Input<String> multiVmGroupId,

  /// The multi VM group name.
  required final pulumi.Input<String> multiVmGroupName,

  /// The Process Server Id.
  required final pulumi.Input<String> processServerId,

  /// The retention drive to use on the MT.
  required final pulumi.Input<String> retentionDrive,

  /// The CS account Id.
  final pulumi.Input<String?>? runAsAccountId,

  /// The VM Name.
  final pulumi.Input<String?>? vmFriendlyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastoreName': ?datastoreName,
      'diskExclusionInput':
          ?pulumi.Input.mapOptionalInputValue<
            InMageDiskExclusionInput,
            Map<String, dynamic>
          >(diskExclusionInput, (value) => value.toMap()),
      'disksToInclude': ?disksToInclude,
      'instanceType': instanceType,
      'masterTargetId': masterTargetId,
      'multiVmGroupId': multiVmGroupId,
      'multiVmGroupName': multiVmGroupName,
      'processServerId': processServerId,
      'retentionDrive': retentionDrive,
      'runAsAccountId': ?runAsAccountId,
      'vmFriendlyName': ?vmFriendlyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreName: pulumi.decodeOptionalInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      diskExclusionInput: pulumi.decodeOptionalObjectInput(
        map['diskExclusionInput'],
        InMageDiskExclusionInput.fromMap,
      ),
      disksToInclude: pulumi.decodeOptionalInput(
        map['disksToInclude'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      masterTargetId: pulumi.decodeInput(
        map['masterTargetId'],
        pulumi.decodeString,
      ),
      multiVmGroupId: pulumi.decodeInput(
        map['multiVmGroupId'],
        pulumi.decodeString,
      ),
      multiVmGroupName: pulumi.decodeInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      processServerId: pulumi.decodeInput(
        map['processServerId'],
        pulumi.decodeString,
      ),
      retentionDrive: pulumi.decodeInput(
        map['retentionDrive'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      vmFriendlyName: pulumi.decodeOptionalInput(
        map['vmFriendlyName'],
        pulumi.decodeString,
      ),
    );
  }
}
