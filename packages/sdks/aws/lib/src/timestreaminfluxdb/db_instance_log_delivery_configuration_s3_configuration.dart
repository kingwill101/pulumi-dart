// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbInstanceLogDeliveryConfigurationS3Configuration({
  /// Name of the S3 bucket to deliver logs to.
  required final pulumi.Input<String> bucketName,

  /// Whether log delivery to the S3 bucket is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName, 'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
