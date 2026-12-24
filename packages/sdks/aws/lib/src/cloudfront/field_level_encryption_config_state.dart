// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_config_content_type_profile_config.dart';
import 'field_level_encryption_config_query_arg_profile_config.dart';

/// Input properties used for looking up and filtering FieldLevelEncryptionConfig resources.
class const FieldLevelEncryptionConfigState({
  /// The Field Level Encryption Config ARN.
  final pulumi.Input<String?>? arn,

  /// Internal value used by CloudFront to allow future updates to the Field Level Encryption Config.
  final pulumi.Input<String?>? callerReference,

  /// An optional comment about the Field Level Encryption Config.
  final pulumi.Input<String?>? comment,

  /// Content Type Profile Config specifies when to forward content if a content type isn't recognized and profiles to use as by default in a request if a query argument doesn't specify a profile to use.
  final pulumi.Input<FieldLevelEncryptionConfigContentTypeProfileConfig?>?
  contentTypeProfileConfig,

  /// The current version of the Field Level Encryption Config. For example: `E2QWRUHAPOMQZL`.
  final pulumi.Input<String?>? etag,

  /// Query Arg Profile Config that specifies when to forward content if a profile isn't found and the profile that can be provided as a query argument in a request.
  final pulumi.Input<FieldLevelEncryptionConfigQueryArgProfileConfig?>?
  queryArgProfileConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'comment': ?comment,
      'contentTypeProfileConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FieldLevelEncryptionConfigContentTypeProfileConfig,
            Map<String, dynamic>
          >(contentTypeProfileConfig, (value) => value.toMap()),
      'etag': ?etag,
      'queryArgProfileConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FieldLevelEncryptionConfigQueryArgProfileConfig,
            Map<String, dynamic>
          >(queryArgProfileConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptionalInput(
        map['callerReference'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      contentTypeProfileConfig: pulumi.decodeOptionalObjectInput(
        map['contentTypeProfileConfig'],
        FieldLevelEncryptionConfigContentTypeProfileConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      queryArgProfileConfig: pulumi.decodeOptionalObjectInput(
        map['queryArgProfileConfig'],
        FieldLevelEncryptionConfigQueryArgProfileConfig.fromMap,
      ),
    );
  }
}
