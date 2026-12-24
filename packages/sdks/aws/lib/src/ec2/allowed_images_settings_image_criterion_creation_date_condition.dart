// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllowedImagesSettingsImageCriterionCreationDateCondition({
  /// Maximum number of days since the AMI was created.
  final pulumi.Input<int?>? maximumDaysSinceCreated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumDaysSinceCreated': ?maximumDaysSinceCreated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumDaysSinceCreated: pulumi.decodeOptionalInput(
        map['maximumDaysSinceCreated'],
        pulumi.decodeInt,
      ),
    );
  }
}
