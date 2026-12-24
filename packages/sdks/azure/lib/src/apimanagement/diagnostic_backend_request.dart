// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_backend_request_data_masking.dart';

class const DiagnosticBackendRequest({
  /// Number of payload bytes to log (up to 8192).
  final pulumi.Input<int?>? bodyBytes,

  /// A `dataMasking` block as defined below.
  final pulumi.Input<DiagnosticBackendRequestDataMasking?>? dataMasking,

  /// Specifies a list of headers to log.
  final pulumi.Input<List<String>?>? headersToLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodyBytes': ?bodyBytes,
      'dataMasking':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticBackendRequestDataMasking,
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
        DiagnosticBackendRequestDataMasking.fromMap,
      ),
      headersToLogs: pulumi.decodeOptionalInput(
        map['headersToLogs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
