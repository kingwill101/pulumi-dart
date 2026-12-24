// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A unprotected disk details.
class const A2AUnprotectedDiskDetailsResponse({
  /// A value indicating whether the disk auto protection is enabled.
  final pulumi.Input<String?>? diskAutoProtectionStatus,

  /// The source lun Id for the data disk.
  final pulumi.Input<int?>? diskLunId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskAutoProtectionStatus': ?diskAutoProtectionStatus,
      'diskLunId': ?diskLunId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskAutoProtectionStatus: pulumi.decodeOptionalInput(
        map['diskAutoProtectionStatus'],
        pulumi.decodeString,
      ),
      diskLunId: pulumi.decodeOptionalInput(map['diskLunId'], pulumi.decodeInt),
    );
  }
}
