// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_worker_log_destination_datadog.dart';
import 'get_app_spec_worker_log_destination_logtail.dart';
import 'get_app_spec_worker_log_destination_open_search.dart';
import 'get_app_spec_worker_log_destination_papertrail.dart';

class const GetAppSpecWorkerLogDestination({
  /// Datadog configuration.
  final pulumi.Input<GetAppSpecWorkerLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<GetAppSpecWorkerLogDestinationLogtail?>? logtail,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<GetAppSpecWorkerLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<GetAppSpecWorkerLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        GetAppSpecWorkerLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        GetAppSpecWorkerLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        GetAppSpecWorkerLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        GetAppSpecWorkerLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
