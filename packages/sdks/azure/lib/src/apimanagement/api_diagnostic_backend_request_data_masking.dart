// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_backend_request_data_masking_header.dart';
import 'api_diagnostic_backend_request_data_masking_query_param.dart';

class const ApiDiagnosticBackendRequestDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<ApiDiagnosticBackendRequestDataMaskingHeader>?>?
  headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<ApiDiagnosticBackendRequestDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticBackendRequestDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticBackendRequestDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticBackendRequestDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticBackendRequestDataMaskingQueryParam,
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
          ApiDiagnosticBackendRequestDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiDiagnosticBackendRequestDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
