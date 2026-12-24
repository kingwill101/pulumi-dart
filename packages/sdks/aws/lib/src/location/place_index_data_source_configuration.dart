// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlaceIndexDataSourceConfiguration({
  /// How the results of an operation will be stored by the caller. Valid values: `SingleUse`, `Storage`. Default: `SingleUse`.
  final pulumi.Input<String?>? intendedUse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'intendedUse': ?intendedUse};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intendedUse: pulumi.decodeOptionalInput(
        map['intendedUse'],
        pulumi.decodeString,
      ),
    );
  }
}
