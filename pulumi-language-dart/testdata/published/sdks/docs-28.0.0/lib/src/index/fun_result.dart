// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by fun.
class const FunResult({
  /// Will be the opposite of in_ can be used to set in_.
  final bool? out,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'out': ?out,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      out: pulumi.decodeOptional(map['out'], pulumi.decodeBool),
    );
  }
}
