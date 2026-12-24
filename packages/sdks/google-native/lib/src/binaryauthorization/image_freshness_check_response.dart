// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An image freshness check, which rejects images that were uploaded before the set number of days ago to the supported repositories.
class const ImageFreshnessCheckResponse({
  /// The max number of days that is allowed since the image was uploaded. Must be greater than zero.
  required final pulumi.Input<int> maxUploadAgeDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxUploadAgeDays': maxUploadAgeDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUploadAgeDays: pulumi.decodeInput(
        map['maxUploadAgeDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
