// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DetectorDatasourcesS3Logs({
  /// If true, enables [S3 protection](https://docs.aws.amazon.com/guardduty/latest/ug/s3-protection.html). Defaults to `true`.
  required final pulumi.Input<bool> enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool));
  }
}
