// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedDiskSasToken resources.
class const ManagedDiskSasTokenState({
  /// The level of access required on the disk. Supported are Read, Write. Changing this forces a new resource to be created.
  ///
  /// Refer to the [SAS creation reference from Azure](https://docs.microsoft.com/rest/api/compute/disks/grant-access)
  /// for additional details on the fields above.
  final pulumi.Input<String?>? accessLevel,

  /// The duration for which the export should be allowed. Should be between 30 & 4294967295 seconds. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? durationInSeconds,

  /// The ID of an existing Managed Disk which should be exported. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedDiskId,

  /// The computed Shared Access Signature (SAS) of the Managed Disk.
  final pulumi.Input<String?>? sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': ?accessLevel,
      'durationInSeconds': ?durationInSeconds,
      'managedDiskId': ?managedDiskId,
      'sasUrl': ?sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeOptionalInput(
        map['accessLevel'],
        pulumi.decodeString,
      ),
      durationInSeconds: pulumi.decodeOptionalInput(
        map['durationInSeconds'],
        pulumi.decodeInt,
      ),
      managedDiskId: pulumi.decodeOptionalInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      sasUrl: pulumi.decodeOptionalInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
