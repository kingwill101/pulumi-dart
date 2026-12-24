// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentNetworkFunctionGroup({
  /// Optional description of the network function group.
  final pulumi.Input<String?>? description,

  /// Name of the network function group container.
  required final pulumi.Input<String> name,

  /// Whether attachment acceptance is required. Either `true`, that attachment acceptance is required, or `false`, that it is not required.
  required final pulumi.Input<bool> requireAttachmentAcceptance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'requireAttachmentAcceptance': requireAttachmentAcceptance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requireAttachmentAcceptance: pulumi.decodeInput(
        map['requireAttachmentAcceptance'],
        pulumi.decodeBool,
      ),
    );
  }
}
