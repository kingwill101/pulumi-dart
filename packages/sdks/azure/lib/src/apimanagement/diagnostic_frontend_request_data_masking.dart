// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_frontend_request_data_masking_header.dart';
import 'diagnostic_frontend_request_data_masking_query_param.dart';

class const DiagnosticFrontendRequestDataMasking({
  /// A `headers` block as defined below.
  final pulumi.Input<List<DiagnosticFrontendRequestDataMaskingHeader>?>?
  headers,

  /// A `queryParams` block as defined below.
  final pulumi.Input<List<DiagnosticFrontendRequestDataMaskingQueryParam>?>?
  queryParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticFrontendRequestDataMaskingHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticFrontendRequestDataMaskingHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticFrontendRequestDataMaskingQueryParam>,
            List<Map<String, dynamic>>
          >(
            queryParams,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticFrontendRequestDataMaskingQueryParam,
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
          DiagnosticFrontendRequestDataMaskingHeader.fromMap,
        ),
      ),
      queryParams: pulumi.decodeOptionalInput(
        map['queryParams'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticFrontendRequestDataMaskingQueryParam.fromMap,
        ),
      ),
    );
  }
}
