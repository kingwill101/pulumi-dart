// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationProtectedFile({
  /// Specifies the base-64 encoded contents of this config file (Sensitive).
  required final pulumi.Input<String> content,

  /// The hash of the contents of this configuration file prefixed by the algorithm used.
  final pulumi.Input<String?>? contentHash,

  /// Specifies the path of this config file.
  required final pulumi.Input<String> virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'contentHash': ?contentHash,
      'virtualPath': virtualPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentHash: pulumi.decodeOptionalInput(
        map['contentHash'],
        pulumi.decodeString,
      ),
      virtualPath: pulumi.decodeInput(map['virtualPath'], pulumi.decodeString),
    );
  }
}
