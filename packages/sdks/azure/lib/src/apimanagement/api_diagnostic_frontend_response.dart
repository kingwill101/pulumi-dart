// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_frontend_response_data_masking.dart';

class const ApiDiagnosticFrontendResponse({
  /// Number of payload bytes to log (up to 8192).
  final pulumi.Input<int?>? bodyBytes,

  /// A `dataMasking` block as defined below.
  final pulumi.Input<ApiDiagnosticFrontendResponseDataMasking?>? dataMasking,

  /// Specifies a list of headers to log.
  final pulumi.Input<List<String>?>? headersToLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodyBytes': ?bodyBytes,
      'dataMasking':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDiagnosticFrontendResponseDataMasking,
            Map<String, dynamic>
          >(dataMasking, (value) => value.toMap()),
      'headersToLogs': ?headersToLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodyBytes: pulumi.decodeOptionalInput(map['bodyBytes'], pulumi.decodeInt),
      dataMasking: pulumi.decodeOptionalObjectInput(
        map['dataMasking'],
        ApiDiagnosticFrontendResponseDataMasking.fromMap,
      ),
      headersToLogs: pulumi.decodeOptionalInput(
        map['headersToLogs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
