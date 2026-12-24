// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_api_validation_response.dart';

class const OpenApiConfigurationResponse({
  /// The open api validation.
  final pulumi.Input<OpenApiValidationResponse?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            OpenApiValidationResponse,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        OpenApiValidationResponse.fromMap,
      ),
    );
  }
}
