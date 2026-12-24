// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultRoute({
  /// Identifier.
  required final pulumi.Input<String> id,

  /// Pattern to match incoming requests against. [Learn more](https://developers.cloudflare.com/workers/configuration/routing/routes/#matching-behavior).
  required final pulumi.Input<String> pattern,

  /// Name of the script to run if the route matches.
  required final pulumi.Input<String> script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'pattern': pattern, 'script': script};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
    );
  }
}
