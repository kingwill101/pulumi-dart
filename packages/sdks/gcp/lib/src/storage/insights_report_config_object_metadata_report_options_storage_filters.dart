// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsReportConfigObjectMetadataReportOptionsStorageFilters({
  /// The filter to use when specifying which bucket to generate inventory reports for.
  final pulumi.Input<String?>? bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': ?bucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
    );
  }
}
