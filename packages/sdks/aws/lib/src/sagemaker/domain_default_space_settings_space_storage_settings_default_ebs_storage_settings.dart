// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsSpaceStorageSettingsDefaultEbsStorageSettings({
  /// The default size of the EBS storage volume for a private space.
  required final pulumi.Input<int> defaultEbsVolumeSizeInGb,

  /// The maximum size of the EBS storage volume for a private space.
  required final pulumi.Input<int> maximumEbsVolumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultEbsVolumeSizeInGb': defaultEbsVolumeSizeInGb,
      'maximumEbsVolumeSizeInGb': maximumEbsVolumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultEbsVolumeSizeInGb: pulumi.decodeInput(
        map['defaultEbsVolumeSizeInGb'],
        pulumi.decodeInt,
      ),
      maximumEbsVolumeSizeInGb: pulumi.decodeInput(
        map['maximumEbsVolumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
