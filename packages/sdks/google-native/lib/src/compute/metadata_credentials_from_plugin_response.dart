// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Custom authenticator credentials. Custom authenticator credentials.
class const MetadataCredentialsFromPluginResponse({
  /// Plugin name.
  required final pulumi.Input<String> name,

  /// A text proto that conforms to a Struct type definition interpreted by the plugin.
  required final pulumi.Input<String> structConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'structConfig': structConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      structConfig: pulumi.decodeInput(
        map['structConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
