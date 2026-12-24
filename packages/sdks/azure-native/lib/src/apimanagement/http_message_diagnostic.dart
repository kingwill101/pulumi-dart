// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'body_diagnostic_settings.dart';
import 'data_masking.dart';

/// Http message diagnostic settings.
class const HttpMessageDiagnostic({
  /// Body logging settings.
  final pulumi.Input<BodyDiagnosticSettings?>? body,

  /// Data masking settings.
  final pulumi.Input<DataMasking?>? dataMasking,

  /// Array of HTTP Headers to log.
  final pulumi.Input<List<String>?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body':
          ?pulumi.Input.mapOptionalInputValue<
            BodyDiagnosticSettings,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'dataMasking':
          ?pulumi.Input.mapOptionalInputValue<
            DataMasking,
            Map<String, dynamic>
          >(dataMasking, (value) => value.toMap()),
      'headers': ?headers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalObjectInput(
        map['body'],
        BodyDiagnosticSettings.fromMap,
      ),
      dataMasking: pulumi.decodeOptionalObjectInput(
        map['dataMasking'],
        DataMasking.fromMap,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
