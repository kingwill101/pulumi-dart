// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'power_query_sink_response.dart';

/// Map Power Query mashup query to sink dataset(s).
class const PowerQuerySinkMappingResponse({
  /// List of sinks mapped to Power Query mashup query.
  final pulumi.Input<List<PowerQuerySinkResponse>?>? dataflowSinks,

  /// Name of the query in Power Query mashup document.
  final pulumi.Input<String?>? queryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowSinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PowerQuerySinkResponse>,
            List<Map<String, dynamic>>
          >(
            dataflowSinks,
            (value) =>
                pulumi.Input.encodeList<
                  PowerQuerySinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryName': ?queryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowSinks: pulumi.decodeOptionalInput(
        map['dataflowSinks'],
        (value) =>
            pulumi.decodeObjectList(value, PowerQuerySinkResponse.fromMap),
      ),
      queryName: pulumi.decodeOptionalInput(
        map['queryName'],
        pulumi.decodeString,
      ),
    );
  }
}
