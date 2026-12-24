// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_query_input.dart';

class const DashboardChartDashboardQuery({
  /// (Output)
  /// This checksum is computed by the server.
  final pulumi.Input<String?>? etag,

  /// Input parameters for the query, such as time windows.
  /// Structure is documented below.
  final pulumi.Input<DashboardChartDashboardQueryInput?>? input,

  /// (Output)
  /// name of the query.
  final pulumi.Input<String?>? name,

  /// The raw query string.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardQueryInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'name': ?name,
      'query': query,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DashboardChartDashboardQueryInput.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
    );
  }
}
