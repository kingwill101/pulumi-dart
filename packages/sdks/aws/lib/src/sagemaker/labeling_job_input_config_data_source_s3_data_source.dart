// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobInputConfigDataSourceS3DataSource({
  /// S3 location of the manifest file that describes the input data objects.
  required final pulumi.Input<String> manifestS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'manifestS3Uri': manifestS3Uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manifestS3Uri: pulumi.decodeInput(
        map['manifestS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
