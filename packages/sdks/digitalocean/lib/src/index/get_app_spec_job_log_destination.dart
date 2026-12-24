// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_job_log_destination_datadog.dart';
import 'get_app_spec_job_log_destination_logtail.dart';
import 'get_app_spec_job_log_destination_open_search.dart';
import 'get_app_spec_job_log_destination_papertrail.dart';

class const GetAppSpecJobLogDestination({
  /// Datadog configuration.
  final pulumi.Input<GetAppSpecJobLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<GetAppSpecJobLogDestinationLogtail?>? logtail,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<GetAppSpecJobLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<GetAppSpecJobLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        GetAppSpecJobLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        GetAppSpecJobLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        GetAppSpecJobLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        GetAppSpecJobLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
