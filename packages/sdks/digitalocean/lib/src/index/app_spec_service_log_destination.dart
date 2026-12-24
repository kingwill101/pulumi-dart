// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_service_log_destination_datadog.dart';
import 'app_spec_service_log_destination_logtail.dart';
import 'app_spec_service_log_destination_open_search.dart';
import 'app_spec_service_log_destination_papertrail.dart';

class const AppSpecServiceLogDestination({
  /// Datadog configuration.
  final pulumi.Input<AppSpecServiceLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<AppSpecServiceLogDestinationLogtail?>? logtail,

  /// Name of the log destination. Minimum length: 2. Maximum length: 42.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<AppSpecServiceLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<AppSpecServiceLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        AppSpecServiceLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        AppSpecServiceLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        AppSpecServiceLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        AppSpecServiceLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
