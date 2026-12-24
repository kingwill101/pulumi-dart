// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_job_log_destination_datadog.dart';
import 'app_spec_job_log_destination_logtail.dart';
import 'app_spec_job_log_destination_open_search.dart';
import 'app_spec_job_log_destination_papertrail.dart';

class const AppSpecJobLogDestination({
  /// Datadog configuration.
  final pulumi.Input<AppSpecJobLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<AppSpecJobLogDestinationLogtail?>? logtail,

  /// Name of the log destination. Minimum length: 2. Maximum length: 42.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<AppSpecJobLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<AppSpecJobLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecJobLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecJobLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecJobLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecJobLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        AppSpecJobLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        AppSpecJobLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        AppSpecJobLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        AppSpecJobLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
