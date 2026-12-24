// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InternetMonitorInternetMeasurementsLogDeliveryS3Config({
  required final pulumi.Input<String> bucketName,
  final pulumi.Input<String?>? bucketPrefix,
  final pulumi.Input<String?>? logDeliveryStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      'logDeliveryStatus': ?logDeliveryStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      logDeliveryStatus: pulumi.decodeOptionalInput(
        map['logDeliveryStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
