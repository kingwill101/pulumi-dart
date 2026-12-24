// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AclAclEntry({
  /// The host. Must be set to "*" for Managed Service for Apache Kafka.
  final pulumi.Input<String?>? host,

  /// The operation type. Allowed values are (case insensitive): ALL, READ,
  /// WRITE, CREATE, DELETE, ALTER, DESCRIBE, CLUSTER_ACTION, DESCRIBE_CONFIGS,
  /// ALTER_CONFIGS, and IDEMPOTENT_WRITE. See https://kafka.apache.org/documentation/#operations_resources_and_protocols
  /// for valid combinations of resourceType and operation for different Kafka API requests.
  required final pulumi.Input<String> operation,

  /// The permission type. Accepted values are (case insensitive): ALLOW, DENY.
  final pulumi.Input<String?>? permissionType,

  /// The principal. Specified as Google Cloud account, with the Kafka StandardAuthorizer prefix User:". For example: "User:test-kafka-client@test-project.iam.gserviceaccount.com". Can be the wildcard "User:*" to refer to all users.
  required final pulumi.Input<String> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'operation': operation,
      'permissionType': ?permissionType,
      'principal': principal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      permissionType: pulumi.decodeOptionalInput(
        map['permissionType'],
        pulumi.decodeString,
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
    );
  }
}
