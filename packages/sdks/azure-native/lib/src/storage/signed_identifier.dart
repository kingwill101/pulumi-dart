// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy.dart';

class const SignedIdentifier({
  /// Access policy
  final pulumi.Input<AccessPolicy?>? accessPolicy,

  /// An unique identifier of the stored access policy.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicy,
            Map<String, dynamic>
          >(accessPolicy, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicy: pulumi.decodeOptionalObjectInput(
        map['accessPolicy'],
        AccessPolicy.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
