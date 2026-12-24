// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header.dart';

/// Wraps the Header object.
class const HeaderOverride({
  /// header embodying a key and a value.
  final pulumi.Input<Header?>? header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          ?pulumi.Input.mapOptionalInputValue<Header, Map<String, dynamic>>(
            header,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeOptionalObjectInput(map['header'], Header.fromMap),
    );
  }
}
