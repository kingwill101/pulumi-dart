// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application definition artifact.
class const ApplicationDefinitionArtifactResponse({
  /// The managed application definition artifact name.
  required final pulumi.Input<String> name,

  /// The managed application definition artifact type.
  required final pulumi.Input<String> type,

  /// The managed application definition artifact blob uri.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
