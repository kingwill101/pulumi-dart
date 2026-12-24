// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountQueuePropertiesLogging({
  /// Indicates whether all delete requests should be logged.
  required final pulumi.Input<bool> delete,

  /// Indicates whether all read requests should be logged.
  required final pulumi.Input<bool> read,

  /// Specifies the number of days that logs will be retained.
  final pulumi.Input<int?>? retentionPolicyDays,

  /// The version of storage analytics to configure.
  required final pulumi.Input<String> version,

  /// Indicates whether all write requests should be logged.
  required final pulumi.Input<bool> write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete': delete,
      'read': read,
      'retentionPolicyDays': ?retentionPolicyDays,
      'version': version,
      'write': write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeInput(map['delete'], pulumi.decodeBool),
      read: pulumi.decodeInput(map['read'], pulumi.decodeBool),
      retentionPolicyDays: pulumi.decodeOptionalInput(
        map['retentionPolicyDays'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      write: pulumi.decodeInput(map['write'], pulumi.decodeBool),
    );
  }
}
