// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentVersionsAgentVersionAttachedFunction({
  /// Description of the function
  required final pulumi.Input<String> description,

  /// FaaS name of the function
  required final pulumi.Input<String> faasName,

  /// FaaS namespace of the function
  required final pulumi.Input<String> faasNamespace,

  /// Function is deleted
  required final pulumi.Input<bool> isDeleted,

  /// Name of the function
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'faasName': faasName,
      'faasNamespace': faasNamespace,
      'isDeleted': isDeleted,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      faasName: pulumi.decodeInput(map['faasName'], pulumi.decodeString),
      faasNamespace: pulumi.decodeInput(
        map['faasNamespace'],
        pulumi.decodeString,
      ),
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
