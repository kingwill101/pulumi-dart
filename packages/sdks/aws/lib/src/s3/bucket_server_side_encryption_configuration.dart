// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_server_side_encryption_configuration_rule.dart';

class const BucketServerSideEncryptionConfiguration({
  /// Single object for server-side encryption by default configuration. See `server_side_encryption_configuration.rule` Block below for details.
  required final pulumi.Input<BucketServerSideEncryptionConfigurationRule> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rule':
          pulumi.Input.mapInputValue<
            BucketServerSideEncryptionConfigurationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rule: pulumi.decodeObjectInput(
        map['rule'],
        BucketServerSideEncryptionConfigurationRule.fromMap,
      ),
    );
  }
}
