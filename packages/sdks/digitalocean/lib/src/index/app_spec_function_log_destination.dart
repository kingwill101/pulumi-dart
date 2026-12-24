// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_function_log_destination_datadog.dart';
import 'app_spec_function_log_destination_logtail.dart';
import 'app_spec_function_log_destination_open_search.dart';
import 'app_spec_function_log_destination_papertrail.dart';

class const AppSpecFunctionLogDestination({
  /// Datadog configuration.
  final pulumi.Input<AppSpecFunctionLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<AppSpecFunctionLogDestinationLogtail?>? logtail,

  /// Name of the log destination. Minimum length: 2. Maximum length: 42.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<AppSpecFunctionLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<AppSpecFunctionLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        AppSpecFunctionLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        AppSpecFunctionLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        AppSpecFunctionLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        AppSpecFunctionLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
