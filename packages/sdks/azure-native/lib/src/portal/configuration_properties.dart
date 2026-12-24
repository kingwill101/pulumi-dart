// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tenant Configuration Properties with Provisioning state
class const ConfigurationProperties({
  /// When flag is set to true Markdown tile will require external storage configuration (URI). The inline content configuration will be prohibited.
  final pulumi.Input<bool?>? enforcePrivateMarkdownStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcePrivateMarkdownStorage': ?enforcePrivateMarkdownStorage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcePrivateMarkdownStorage: pulumi.decodeOptionalInput(
        map['enforcePrivateMarkdownStorage'],
        pulumi.decodeBool,
      ),
    );
  }
}
