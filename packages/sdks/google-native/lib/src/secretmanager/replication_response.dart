// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_response.dart';
import 'user_managed_response.dart';

/// A policy that defines the replication and encryption configuration of data.
class const ReplicationResponse({
  /// The Secret will automatically be replicated without any restrictions.
  required final pulumi.Input<AutomaticResponse> automatic,

  /// The Secret will only be replicated into the locations specified.
  required final pulumi.Input<UserManagedResponse> userManaged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic':
          pulumi.Input.mapInputValue<AutomaticResponse, Map<String, dynamic>>(
            automatic,
            (value) => value.toMap(),
          ),
      'userManaged':
          pulumi.Input.mapInputValue<UserManagedResponse, Map<String, dynamic>>(
            userManaged,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeObjectInput(
        map['automatic'],
        AutomaticResponse.fromMap,
      ),
      userManaged: pulumi.decodeObjectInput(
        map['userManaged'],
        UserManagedResponse.fromMap,
      ),
    );
  }
}
