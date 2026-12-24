// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_backend_request_data_masking_header.dart';
import 'diagnostic_backend_request_data_masking_query_param.dart';

class const DiagnosticBackendRequestDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<DiagnosticBackendRequestDataMaskingHeader>?>? headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<DiagnosticBackendRequestDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticBackendRequestDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticBackendRequestDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticBackendRequestDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticBackendRequestDataMaskingQueryParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticBackendRequestDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticBackendRequestDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
