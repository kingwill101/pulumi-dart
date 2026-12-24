// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_frontend_request_data_masking_header.dart';
import 'api_diagnostic_frontend_request_data_masking_query_param.dart';

class const ApiDiagnosticFrontendRequestDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<ApiDiagnosticFrontendRequestDataMaskingHeader>?>?
  headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<ApiDiagnosticFrontendRequestDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticFrontendRequestDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticFrontendRequestDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiDiagnosticFrontendRequestDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  ApiDiagnosticFrontendRequestDataMaskingQueryParam,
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
          ApiDiagnosticFrontendRequestDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiDiagnosticFrontendRequestDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
