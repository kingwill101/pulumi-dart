// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllowedImagesSettingsImageCriterionDeprecationTimeCondition({
  /// Maximum number of days since the AMI was deprecated. Setting this to `0` means no deprecated images are allowed.
  final pulumi.Input<int?>? maximumDaysSinceDeprecated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumDaysSinceDeprecated': ?maximumDaysSinceDeprecated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumDaysSinceDeprecated: pulumi.decodeOptionalInput(
        map['maximumDaysSinceDeprecated'],
        pulumi.decodeInt,
      ),
    );
  }
}
