// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMapConfiguration({
  /// The map style selected from an available data provider.
  required final pulumi.Input<String> style,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'style': style};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(style: pulumi.decodeInput(map['style'], pulumi.decodeString));
  }
}
