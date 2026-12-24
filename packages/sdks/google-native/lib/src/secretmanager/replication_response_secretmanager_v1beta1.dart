// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_managed_response_secretmanager_v1beta1.dart';

/// A policy that defines the replication configuration of data.
class const ReplicationResponseSecretmanagerV1beta1({
  /// The Secret will automatically be replicated without any restrictions.
  required final pulumi.Input<Map<String, dynamic>> automatic,

  /// The Secret will only be replicated into the locations specified.
  required final pulumi.Input<UserManagedResponseSecretmanagerV1beta1>
  userManaged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': automatic,
      'userManaged':
          pulumi.Input.mapInputValue<
            UserManagedResponseSecretmanagerV1beta1,
            Map<String, dynamic>
          >(userManaged, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeInput(
        map['automatic'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      userManaged: pulumi.decodeObjectInput(
        map['userManaged'],
        UserManagedResponseSecretmanagerV1beta1.fromMap,
      ),
    );
  }
}
