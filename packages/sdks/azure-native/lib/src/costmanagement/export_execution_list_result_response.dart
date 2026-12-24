// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_run_response.dart';

/// Result of listing the run history of an export.
class const ExportExecutionListResultResponse({
  /// A list of export runs.
  required final pulumi.Input<List<ExportRunResponse>> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          pulumi.Input.mapInputValue<
            List<ExportRunResponse>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  ExportRunResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(
        map['value'],
        (value) => pulumi.decodeObjectList(value, ExportRunResponse.fromMap),
      ),
    );
  }
}
