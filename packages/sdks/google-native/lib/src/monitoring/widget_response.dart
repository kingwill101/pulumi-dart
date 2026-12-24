// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_chart_response.dart';
import 'collapsible_group_response.dart';
import 'error_reporting_panel_response.dart';
import 'incident_list_response.dart';
import 'logs_panel_response.dart';
import 'pie_chart_response.dart';
import 'scorecard_response.dart';
import 'text_response.dart';
import 'time_series_table_response.dart';
import 'xy_chart_response.dart';

/// Widget contains a single dashboard component and configuration of how to present the component in the dashboard.
class const WidgetResponse({
  /// A chart of alert policy data.
  required final pulumi.Input<AlertChartResponse> alertChart,

  /// A blank space.
  required final pulumi.Input<Map<String, dynamic>> blank,

  /// A widget that groups the other widgets. All widgets that are within the area spanned by the grouping widget are considered member widgets.
  required final pulumi.Input<CollapsibleGroupResponse> collapsibleGroup,

  /// A widget that displays a list of error groups.
  required final pulumi.Input<ErrorReportingPanelResponse> errorReportingPanel,

  /// A widget that shows list of incidents.
  required final pulumi.Input<IncidentListResponse> incidentList,

  /// A widget that shows a stream of logs.
  required final pulumi.Input<LogsPanelResponse> logsPanel,

  /// A widget that displays timeseries data as a pie chart.
  required final pulumi.Input<PieChartResponse> pieChart,

  /// A scorecard summarizing time series data.
  required final pulumi.Input<ScorecardResponse> scorecard,

  /// A raw string or markdown displaying textual content.
  required final pulumi.Input<TextResponse> text,

  /// A widget that displays time series data in a tabular format.
  required final pulumi.Input<TimeSeriesTableResponse> timeSeriesTable,

  /// Optional. The title of the widget.
  required final pulumi.Input<String> title,

  /// A chart of time series data.
  required final pulumi.Input<XyChartResponse> xyChart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertChart':
          pulumi.Input.mapInputValue<AlertChartResponse, Map<String, dynamic>>(
            alertChart,
            (value) => value.toMap(),
          ),
      'blank': blank,
      'collapsibleGroup':
          pulumi.Input.mapInputValue<
            CollapsibleGroupResponse,
            Map<String, dynamic>
          >(collapsibleGroup, (value) => value.toMap()),
      'errorReportingPanel':
          pulumi.Input.mapInputValue<
            ErrorReportingPanelResponse,
            Map<String, dynamic>
          >(errorReportingPanel, (value) => value.toMap()),
      'incidentList':
          pulumi.Input.mapInputValue<
            IncidentListResponse,
            Map<String, dynamic>
          >(incidentList, (value) => value.toMap()),
      'logsPanel':
          pulumi.Input.mapInputValue<LogsPanelResponse, Map<String, dynamic>>(
            logsPanel,
            (value) => value.toMap(),
          ),
      'pieChart':
          pulumi.Input.mapInputValue<PieChartResponse, Map<String, dynamic>>(
            pieChart,
            (value) => value.toMap(),
          ),
      'scorecard':
          pulumi.Input.mapInputValue<ScorecardResponse, Map<String, dynamic>>(
            scorecard,
            (value) => value.toMap(),
          ),
      'text': pulumi.Input.mapInputValue<TextResponse, Map<String, dynamic>>(
        text,
        (value) => value.toMap(),
      ),
      'timeSeriesTable':
          pulumi.Input.mapInputValue<
            TimeSeriesTableResponse,
            Map<String, dynamic>
          >(timeSeriesTable, (value) => value.toMap()),
      'title': title,
      'xyChart':
          pulumi.Input.mapInputValue<XyChartResponse, Map<String, dynamic>>(
            xyChart,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertChart: pulumi.decodeObjectInput(
        map['alertChart'],
        AlertChartResponse.fromMap,
      ),
      blank: pulumi.decodeInput(
        map['blank'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      collapsibleGroup: pulumi.decodeObjectInput(
        map['collapsibleGroup'],
        CollapsibleGroupResponse.fromMap,
      ),
      errorReportingPanel: pulumi.decodeObjectInput(
        map['errorReportingPanel'],
        ErrorReportingPanelResponse.fromMap,
      ),
      incidentList: pulumi.decodeObjectInput(
        map['incidentList'],
        IncidentListResponse.fromMap,
      ),
      logsPanel: pulumi.decodeObjectInput(
        map['logsPanel'],
        LogsPanelResponse.fromMap,
      ),
      pieChart: pulumi.decodeObjectInput(
        map['pieChart'],
        PieChartResponse.fromMap,
      ),
      scorecard: pulumi.decodeObjectInput(
        map['scorecard'],
        ScorecardResponse.fromMap,
      ),
      text: pulumi.decodeObjectInput(map['text'], TextResponse.fromMap),
      timeSeriesTable: pulumi.decodeObjectInput(
        map['timeSeriesTable'],
        TimeSeriesTableResponse.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      xyChart: pulumi.decodeObjectInput(
        map['xyChart'],
        XyChartResponse.fromMap,
      ),
    );
  }
}
