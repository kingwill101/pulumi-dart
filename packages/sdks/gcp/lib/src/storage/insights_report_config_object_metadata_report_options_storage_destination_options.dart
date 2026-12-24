// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsReportConfigObjectMetadataReportOptionsStorageDestinationOptions({
  /// The destination bucket that stores the generated inventory reports.
  required final pulumi.Input<String> bucket,

  /// The path within the destination bucket to store generated inventory reports.
  final pulumi.Input<String?>? destinationPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'destinationPath': ?destinationPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      destinationPath: pulumi.decodeOptionalInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
    );
  }
}
