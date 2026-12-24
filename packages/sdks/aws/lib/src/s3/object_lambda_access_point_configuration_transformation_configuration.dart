// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_lambda_access_point_configuration_transformation_configuration_content_transformation.dart';

class const ObjectLambdaAccessPointConfigurationTransformationConfiguration({
  /// Actions of an Object Lambda Access Point configuration. Valid values: `GetObject`, `HeadObject`, `ListObjects`, `ListObjectsV2`.
  required final pulumi.Input<List<String>> actions,

  /// Content transformation of an Object Lambda Access Point configuration. See `contentTransformation` Block below for more details.
  required final pulumi.Input<
    ObjectLambdaAccessPointConfigurationTransformationConfigurationContentTransformation
  >
  contentTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'contentTransformation':
          pulumi.Input.mapInputValue<
            ObjectLambdaAccessPointConfigurationTransformationConfigurationContentTransformation,
            Map<String, dynamic>
          >(contentTransformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contentTransformation: pulumi.decodeObjectInput(
        map['contentTransformation'],
        ObjectLambdaAccessPointConfigurationTransformationConfigurationContentTransformation
            .fromMap,
      ),
    );
  }
}
