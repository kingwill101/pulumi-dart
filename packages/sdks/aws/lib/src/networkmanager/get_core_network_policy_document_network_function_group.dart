// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetCoreNetworkPolicyDocumentNetworkFunctionGroup {
  /// Optional description of the network function group.
  final pulumi.Input<String?>? description;
  /// Name of the network function group container.
  final pulumi.Input<String> name;
  /// Whether attachment acceptance is required. Either `true`, that attachment acceptance is required, or `false`, that it is not required.
  final pulumi.Input<bool> requireAttachmentAcceptance;

  /// Creates a new [GetCoreNetworkPolicyDocumentNetworkFunctionGroup].
  /// [description] Optional description of the network function group.
  /// [name] Name of the network function group container.
  /// [requireAttachmentAcceptance] Whether attachment acceptance is required. Either `true`, that attachment acceptance is required, or `false`, that it is not required.
  const GetCoreNetworkPolicyDocumentNetworkFunctionGroup({
    this.description,
    required this.name,
    required this.requireAttachmentAcceptance,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'requireAttachmentAcceptance': requireAttachmentAcceptance,
    };
  }

  factory GetCoreNetworkPolicyDocumentNetworkFunctionGroup.fromMap(Map<String, dynamic> map) {
    return GetCoreNetworkPolicyDocumentNetworkFunctionGroup(
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: pulumi.Input.fromValue(map['name'] as String),
      requireAttachmentAcceptance: pulumi.Input.fromValue(map['requireAttachmentAcceptance'] as bool),
    );
  }
}
