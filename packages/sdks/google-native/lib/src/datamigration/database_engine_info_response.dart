// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The type and version of a source or destination database.
class const DatabaseEngineInfoResponse({
  /// Engine type.
  required final pulumi.Input<String> engine,

  /// Engine version, for example "12.c.1".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engine': engine, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
