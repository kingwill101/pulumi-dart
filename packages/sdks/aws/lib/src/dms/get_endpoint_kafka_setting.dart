// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointKafkaSetting({
  required final pulumi.Input<String> broker,
  required final pulumi.Input<bool> includeControlDetails,
  required final pulumi.Input<bool> includeNullAndEmpty,
  required final pulumi.Input<bool> includePartitionValue,
  required final pulumi.Input<bool> includeTableAlterOperations,
  required final pulumi.Input<bool> includeTransactionDetails,
  required final pulumi.Input<String> messageFormat,
  required final pulumi.Input<int> messageMaxBytes,
  required final pulumi.Input<bool> noHexPrefix,
  required final pulumi.Input<bool> partitionIncludeSchemaTable,
  required final pulumi.Input<String> saslMechanism,
  required final pulumi.Input<String> saslPassword,
  required final pulumi.Input<String> saslUsername,
  required final pulumi.Input<String> securityProtocol,
  required final pulumi.Input<String> sslCaCertificateArn,
  required final pulumi.Input<String> sslClientCertificateArn,
  required final pulumi.Input<String> sslClientKeyArn,
  required final pulumi.Input<String> sslClientKeyPassword,
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'broker': broker,
      'includeControlDetails': includeControlDetails,
      'includeNullAndEmpty': includeNullAndEmpty,
      'includePartitionValue': includePartitionValue,
      'includeTableAlterOperations': includeTableAlterOperations,
      'includeTransactionDetails': includeTransactionDetails,
      'messageFormat': messageFormat,
      'messageMaxBytes': messageMaxBytes,
      'noHexPrefix': noHexPrefix,
      'partitionIncludeSchemaTable': partitionIncludeSchemaTable,
      'saslMechanism': saslMechanism,
      'saslPassword': saslPassword,
      'saslUsername': saslUsername,
      'securityProtocol': securityProtocol,
      'sslCaCertificateArn': sslCaCertificateArn,
      'sslClientCertificateArn': sslClientCertificateArn,
      'sslClientKeyArn': sslClientKeyArn,
      'sslClientKeyPassword': sslClientKeyPassword,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      broker: pulumi.decodeInput(map['broker'], pulumi.decodeString),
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
      messageMaxBytes: pulumi.decodeInput(
        map['messageMaxBytes'],
        pulumi.decodeInt,
      ),
      noHexPrefix: pulumi.decodeInput(map['noHexPrefix'], pulumi.decodeBool),
      partitionIncludeSchemaTable: pulumi.decodeInput(
        map['partitionIncludeSchemaTable'],
        pulumi.decodeBool,
      ),
      saslMechanism: pulumi.decodeInput(
        map['saslMechanism'],
        pulumi.decodeString,
      ),
      saslPassword: pulumi.decodeInput(
        map['saslPassword'],
        pulumi.decodeString,
      ),
      saslUsername: pulumi.decodeInput(
        map['saslUsername'],
        pulumi.decodeString,
      ),
      securityProtocol: pulumi.decodeInput(
        map['securityProtocol'],
        pulumi.decodeString,
      ),
      sslCaCertificateArn: pulumi.decodeInput(
        map['sslCaCertificateArn'],
        pulumi.decodeString,
      ),
      sslClientCertificateArn: pulumi.decodeInput(
        map['sslClientCertificateArn'],
        pulumi.decodeString,
      ),
      sslClientKeyArn: pulumi.decodeInput(
        map['sslClientKeyArn'],
        pulumi.decodeString,
      ),
      sslClientKeyPassword: pulumi.decodeInput(
        map['sslClientKeyPassword'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
