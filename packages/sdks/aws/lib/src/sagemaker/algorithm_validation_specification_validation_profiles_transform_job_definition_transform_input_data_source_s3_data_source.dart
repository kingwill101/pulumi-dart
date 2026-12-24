// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSourceS3DataSource({
  required final pulumi.Input<String> s3DataType,
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3DataType': s3DataType, 's3Uri': s3Uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3DataType: pulumi.decodeInput(map['s3DataType'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
