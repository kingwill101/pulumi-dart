// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Custom authenticator credentials. Custom authenticator credentials.
class const MetadataCredentialsFromPlugin({
  /// Plugin name.
  final pulumi.Input<String?>? name,

  /// A text proto that conforms to a Struct type definition interpreted by the plugin.
  final pulumi.Input<String?>? structConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'structConfig': ?structConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      structConfig: pulumi.decodeOptionalInput(
        map['structConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
