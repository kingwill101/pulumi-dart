// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response.dart';

/// Wraps the Header object.
class const HeaderOverrideResponse({
  /// header embodying a key and a value.
  required final pulumi.Input<HeaderResponse> header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          pulumi.Input.mapInputValue<HeaderResponse, Map<String, dynamic>>(
            header,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeObjectInput(map['header'], HeaderResponse.fromMap),
    );
  }
}
