// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpaceSpaceSettingsSpaceStorageSettingsEbsStorageSettings({
  /// The size of an EBS storage volume for a space.
  required final pulumi.Input<int> ebsVolumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ebsVolumeSizeInGb': ebsVolumeSizeInGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsVolumeSizeInGb: pulumi.decodeInput(
        map['ebsVolumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
