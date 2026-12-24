// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggingConfigurationDestinationConfigurationS3({
  /// Name of the Amazon S3 bucket where chat activity will be logged.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> bucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
    );
  }
}
