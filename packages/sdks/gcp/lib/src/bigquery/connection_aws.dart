// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_aws_access_role.dart';

class const ConnectionAws({
  /// Authentication using Google owned service account to assume into customer's AWS IAM Role.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionAwsAccessRole> accessRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRole':
          pulumi.Input.mapInputValue<
            ConnectionAwsAccessRole,
            Map<String, dynamic>
          >(accessRole, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRole: pulumi.decodeObjectInput(
        map['accessRole'],
        ConnectionAwsAccessRole.fromMap,
      ),
    );
  }
}
