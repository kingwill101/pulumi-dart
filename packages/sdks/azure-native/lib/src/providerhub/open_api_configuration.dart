// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_api_validation.dart';

class const OpenApiConfiguration({
  /// The open api validation.
  final pulumi.Input<OpenApiValidation?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            OpenApiValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        OpenApiValidation.fromMap,
      ),
    );
  }
}
