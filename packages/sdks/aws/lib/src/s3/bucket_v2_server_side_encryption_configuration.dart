// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_server_side_encryption_configuration_rule.dart';

class const BucketV2ServerSideEncryptionConfiguration({
  /// Single object for server-side encryption by default configuration. See `server_side_encryption_configuration.rule` Block below for details.
  required final pulumi.Input<
    List<BucketV2ServerSideEncryptionConfigurationRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<BucketV2ServerSideEncryptionConfigurationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ServerSideEncryptionConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ServerSideEncryptionConfigurationRule.fromMap,
        ),
      ),
    );
  }
}
