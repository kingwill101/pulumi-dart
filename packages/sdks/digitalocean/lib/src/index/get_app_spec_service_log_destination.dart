// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_log_destination_datadog.dart';
import 'get_app_spec_service_log_destination_logtail.dart';
import 'get_app_spec_service_log_destination_open_search.dart';
import 'get_app_spec_service_log_destination_papertrail.dart';

class const GetAppSpecServiceLogDestination({
  /// Datadog configuration.
  final pulumi.Input<GetAppSpecServiceLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<GetAppSpecServiceLogDestinationLogtail?>? logtail,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<GetAppSpecServiceLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<GetAppSpecServiceLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        GetAppSpecServiceLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        GetAppSpecServiceLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        GetAppSpecServiceLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        GetAppSpecServiceLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
