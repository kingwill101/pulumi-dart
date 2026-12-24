// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceConfigurationS3ConfigurationDocumentsMetadataConfiguration({
  /// Prefix used to filter metadata configuration files in the AWS S3 bucket. The S3 bucket might contain multiple metadata files. Use `s3Prefix` to include only the desired metadata files.
  final pulumi.Input<String?>? s3Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3Prefix': ?s3Prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
