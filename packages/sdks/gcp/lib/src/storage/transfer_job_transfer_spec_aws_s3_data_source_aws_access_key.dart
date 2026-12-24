// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecAwsS3DataSourceAwsAccessKey({
  /// AWS Key ID.
  required final pulumi.Input<String> accessKeyId,

  /// AWS Secret Access Key.
  required final pulumi.Input<String> secretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'secretAccessKey': secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
