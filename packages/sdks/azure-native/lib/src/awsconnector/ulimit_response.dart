// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Ulimit
class const UlimitResponse({
  /// The hard limit for the ``ulimit`` type.
  final pulumi.Input<int?>? hardLimit,

  /// The ``type`` of the ``ulimit``.
  final pulumi.Input<String?>? name,

  /// The soft limit for the ``ulimit`` type.
  final pulumi.Input<int?>? softLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardLimit': ?hardLimit,
      'name': ?name,
      'softLimit': ?softLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardLimit: pulumi.decodeOptionalInput(map['hardLimit'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      softLimit: pulumi.decodeOptionalInput(map['softLimit'], pulumi.decodeInt),
    );
  }
}
