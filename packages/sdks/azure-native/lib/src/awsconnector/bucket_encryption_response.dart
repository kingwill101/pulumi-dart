// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_side_encryption_rule_response.dart';

/// Definition of BucketEncryption
class const BucketEncryptionResponse({
  /// Specifies the default server-side-encryption configuration.
  final pulumi.Input<List<ServerSideEncryptionRuleResponse>?>?
  serverSideEncryptionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerSideEncryptionRuleResponse>,
            List<Map<String, dynamic>>
          >(
            serverSideEncryptionConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  ServerSideEncryptionRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverSideEncryptionConfiguration: pulumi.decodeOptionalInput(
        map['serverSideEncryptionConfiguration'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerSideEncryptionRuleResponse.fromMap,
        ),
      ),
    );
  }
}
