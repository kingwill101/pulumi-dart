// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketMetadataConfigurationMetadataConfigurationDestination({
  /// ARN of the table bucket where the metadata configuration is stored.
  required final pulumi.Input<String> tableBucketArn,

  /// Type of the table bucket where the metadata configuration is stored.
  required final pulumi.Input<String> tableBucketType,

  /// Namespace in the table bucket where the metadata tables for the metadata configuration are stored.
  required final pulumi.Input<String> tableNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tableBucketArn': tableBucketArn,
      'tableBucketType': tableBucketType,
      'tableNamespace': tableNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableBucketArn: pulumi.decodeInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
      tableBucketType: pulumi.decodeInput(
        map['tableBucketType'],
        pulumi.decodeString,
      ),
      tableNamespace: pulumi.decodeInput(
        map['tableNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
