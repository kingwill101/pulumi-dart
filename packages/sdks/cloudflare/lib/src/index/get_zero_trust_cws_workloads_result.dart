// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsWorkloadsResult({
  required final pulumi.Input<String> createdAt,

  /// Optional free-form description.
  required final pulumi.Input<String> description,

  /// Filter expression selecting the requests this workload matches. Maximum 4096 UTF-8 bytes.
  required final pulumi.Input<String> filter,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Human-readable handle; unique per account.
  required final pulumi.Input<String> name,

  /// Tags attached to this workload
  required final pulumi.Input<Map<String, String>> tags,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'filter': filter,
      'id': id,
      'name': name,
      'tags': tags,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
