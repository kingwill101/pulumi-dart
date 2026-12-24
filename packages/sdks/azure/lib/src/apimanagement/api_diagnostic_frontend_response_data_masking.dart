// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_frontend_response_data_masking_header.dart';
import 'api_diagnostic_frontend_response_data_masking_query_param.dart';

class const ApiDiagnosticFrontendResponseDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<ApiDiagnosticFrontendResponseDataMaskingHeader>?>?
  headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<ApiDiagnosticFrontendResponseDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticFrontendResponseDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticFrontendResponseDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticFrontendResponseDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticFrontendResponseDataMaskingQueryParam,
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
          ApiDiagnosticFrontendResponseDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiDiagnosticFrontendResponseDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
