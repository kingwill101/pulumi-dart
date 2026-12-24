// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpCustomPromptTopicsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> description,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> profileId,
  required final pulumi.Input<String> topic,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'enabled': enabled,
      'id': id,
      'name': name,
      'profileId': profileId,
      'topic': topic,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
