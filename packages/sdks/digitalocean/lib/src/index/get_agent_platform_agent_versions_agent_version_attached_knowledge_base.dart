// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentVersionsAgentVersionAttachedKnowledgeBase({
  /// Whether the knowledge base is deleted
  required final pulumi.Input<bool> isDeleted,

  /// Name of the knowledge base
  required final pulumi.Input<String> name,

  /// Knowledge base UUID
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDeleted': isDeleted,
      'name': name,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
