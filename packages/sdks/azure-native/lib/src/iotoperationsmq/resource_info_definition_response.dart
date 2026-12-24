// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceInfoDefinition properties of Basic Rule. This defines the objects that represent the actions or topics, such as - method.Connect, method.Publish, etc.
class const ResourceInfoDefinitionResponse({
  /// The type of action that the clients can perform on the broker: Connect, Publish or Subscribe.
  required final pulumi.Input<String> method,

  /// A list of topics or topic patterns that match the topics that the clients can publish or subscribe to. This subfield is required if the method is Publish or Subscribe.
  final pulumi.Input<List<String>?>? topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': method, 'topics': ?topics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
