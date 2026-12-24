// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_backend_response_data_masking_header.dart';
import 'api_diagnostic_backend_response_data_masking_query_param.dart';

class const ApiDiagnosticBackendResponseDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<ApiDiagnosticBackendResponseDataMaskingHeader>?>?
  headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<ApiDiagnosticBackendResponseDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticBackendResponseDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticBackendResponseDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticBackendResponseDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticBackendResponseDataMaskingQueryParam,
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
          ApiDiagnosticBackendResponseDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiDiagnosticBackendResponseDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
