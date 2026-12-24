// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'body_diagnostic_settings_response.dart';
import 'data_masking_response.dart';

/// Http message diagnostic settings.
class const HttpMessageDiagnosticResponse({
  /// Body logging settings.
  final pulumi.Input<BodyDiagnosticSettingsResponse?>? body,

  /// Data masking settings.
  final pulumi.Input<DataMaskingResponse?>? dataMasking,

  /// Array of HTTP Headers to log.
  final pulumi.Input<List<String>?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body':
          ?pulumi.Input.mapOptionalInputValue<
            BodyDiagnosticSettingsResponse,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'dataMasking':
          ?pulumi.Input.mapOptionalInputValue<
            DataMaskingResponse,
            Map<String, dynamic>
          >(dataMasking, (value) => value.toMap()),
      'headers': ?headers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalObjectInput(
        map['body'],
        BodyDiagnosticSettingsResponse.fromMap,
      ),
      dataMasking: pulumi.decodeOptionalObjectInput(
        map['dataMasking'],
        DataMaskingResponse.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
