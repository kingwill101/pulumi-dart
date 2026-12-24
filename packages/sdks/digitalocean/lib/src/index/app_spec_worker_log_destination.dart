// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_worker_log_destination_datadog.dart';
import 'app_spec_worker_log_destination_logtail.dart';
import 'app_spec_worker_log_destination_open_search.dart';
import 'app_spec_worker_log_destination_papertrail.dart';

class const AppSpecWorkerLogDestination({
  /// Datadog configuration.
  final pulumi.Input<AppSpecWorkerLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<AppSpecWorkerLogDestinationLogtail?>? logtail,

  /// Name of the log destination. Minimum length: 2. Maximum length: 42.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<AppSpecWorkerLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<AppSpecWorkerLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        AppSpecWorkerLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        AppSpecWorkerLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        AppSpecWorkerLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        AppSpecWorkerLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
