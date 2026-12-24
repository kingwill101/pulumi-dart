// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferenceAcceleratorsAccelerator({
  /// The date and time when the accelerator was created.
  required final pulumi.Input<String> createdAt,

  /// The unique ID of the accelerator.
  required final pulumi.Input<String> id,

  /// The name of the accelerator.
  required final pulumi.Input<String> name,

  /// The slug identifier for the accelerator type.
  required final pulumi.Input<String> slug,

  /// The current status of the accelerator.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'slug': slug,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
