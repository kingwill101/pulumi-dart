// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_build_config_code_config_s3_object.dart';

class const FunctionRevisionBuildConfigCodeConfig({
  /// Amazon S3 location of the deployment artifact. See `build_config.code_config.s3_object` Block below.
  required final pulumi.Input<FunctionRevisionBuildConfigCodeConfigS3Object>
  s3Object,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Object':
          pulumi.Input.mapInputValue<
            FunctionRevisionBuildConfigCodeConfigS3Object,
            Map<String, dynamic>
          >(s3Object, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Object: pulumi.decodeObjectInput(
        map['s3Object'],
        FunctionRevisionBuildConfigCodeConfigS3Object.fromMap,
      ),
    );
  }
}
