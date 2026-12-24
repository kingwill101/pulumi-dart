// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuilderConfig({
  /// Name of an existing buildx builder to use.
  ///
  /// Only `docker-container`, `kubernetes`, or `remote` drivers are
  /// supported. The legacy `docker` driver is not supported.
  ///
  /// Equivalent to Docker's `--builder` flag.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
