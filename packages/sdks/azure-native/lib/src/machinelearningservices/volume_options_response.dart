// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeOptionsResponse({
  /// Indicate whether volume is nocopy
  final pulumi.Input<bool?>? nocopy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nocopy': ?nocopy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nocopy: pulumi.decodeOptionalInput(map['nocopy'], pulumi.decodeBool),
    );
  }
}
