// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointKinesisSetting({
  required final pulumi.Input<bool> includeControlDetails,
  required final pulumi.Input<bool> includeNullAndEmpty,
  required final pulumi.Input<bool> includePartitionValue,
  required final pulumi.Input<bool> includeTableAlterOperations,
  required final pulumi.Input<bool> includeTransactionDetails,
  required final pulumi.Input<String> messageFormat,
  required final pulumi.Input<bool> partitionIncludeSchemaTable,
  required final pulumi.Input<String> serviceAccessRoleArn,
  required final pulumi.Input<String> streamArn,
  required final pulumi.Input<bool> useLargeIntegerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeControlDetails': includeControlDetails,
      'includeNullAndEmpty': includeNullAndEmpty,
      'includePartitionValue': includePartitionValue,
      'includeTableAlterOperations': includeTableAlterOperations,
      'includeTransactionDetails': includeTransactionDetails,
      'messageFormat': messageFormat,
      'partitionIncludeSchemaTable': partitionIncludeSchemaTable,
      'serviceAccessRoleArn': serviceAccessRoleArn,
      'streamArn': streamArn,
      'useLargeIntegerValue': useLargeIntegerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeControlDetails: pulumi.decodeInput(
        map['includeControlDetails'],
        pulumi.decodeBool,
      ),
      includeNullAndEmpty: pulumi.decodeInput(
        map['includeNullAndEmpty'],
        pulumi.decodeBool,
      ),
      includePartitionValue: pulumi.decodeInput(
        map['includePartitionValue'],
        pulumi.decodeBool,
      ),
      includeTableAlterOperations: pulumi.decodeInput(
        map['includeTableAlterOperations'],
        pulumi.decodeBool,
      ),
      includeTransactionDetails: pulumi.decodeInput(
        map['includeTransactionDetails'],
        pulumi.decodeBool,
      ),
      messageFormat: pulumi.decodeInput(
        map['messageFormat'],
        pulumi.decodeString,
      ),
      partitionIncludeSchemaTable: pulumi.decodeInput(
        map['partitionIncludeSchemaTable'],
        pulumi.decodeBool,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
      useLargeIntegerValue: pulumi.decodeInput(
        map['useLargeIntegerValue'],
        pulumi.decodeBool,
      ),
    );
  }
}
