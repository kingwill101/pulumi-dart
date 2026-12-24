// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message defining the database engine and provider.
class const DatabaseTypeResponseDatamigrationV1beta1({
  /// The database engine.
  required final pulumi.Input<String> engine,

  /// The database provider.
  required final pulumi.Input<String> provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engine': engine, 'provider': provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
    );
  }
}
