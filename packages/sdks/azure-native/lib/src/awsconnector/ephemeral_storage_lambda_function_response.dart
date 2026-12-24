// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EphemeralStorage
class const EphemeralStorageLambdaFunctionResponse({
  /// The size of the function's ``/tmp`` directory.
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
