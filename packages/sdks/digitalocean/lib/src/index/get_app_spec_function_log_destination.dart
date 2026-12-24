// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_function_log_destination_datadog.dart';
import 'get_app_spec_function_log_destination_logtail.dart';
import 'get_app_spec_function_log_destination_open_search.dart';
import 'get_app_spec_function_log_destination_papertrail.dart';

class const GetAppSpecFunctionLogDestination({
  /// Datadog configuration.
  final pulumi.Input<GetAppSpecFunctionLogDestinationDatadog?>? datadog,

  /// Logtail configuration.
  final pulumi.Input<GetAppSpecFunctionLogDestinationLogtail?>? logtail,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// OpenSearch configuration.
  final pulumi.Input<GetAppSpecFunctionLogDestinationOpenSearch?>? openSearch,

  /// Papertrail configuration.
  final pulumi.Input<GetAppSpecFunctionLogDestinationPapertrail?>? papertrail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionLogDestinationDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'logtail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionLogDestinationLogtail,
            Map<String, dynamic>
          >(logtail, (value) => value.toMap()),
      'name': name,
      'openSearch':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionLogDestinationOpenSearch,
            Map<String, dynamic>
          >(openSearch, (value) => value.toMap()),
      'papertrail':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionLogDestinationPapertrail,
            Map<String, dynamic>
          >(papertrail, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        GetAppSpecFunctionLogDestinationDatadog.fromMap,
      ),
      logtail: pulumi.decodeOptionalObjectInput(
        map['logtail'],
        GetAppSpecFunctionLogDestinationLogtail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openSearch: pulumi.decodeOptionalObjectInput(
        map['openSearch'],
        GetAppSpecFunctionLogDestinationOpenSearch.fromMap,
      ),
      papertrail: pulumi.decodeOptionalObjectInput(
        map['papertrail'],
        GetAppSpecFunctionLogDestinationPapertrail.fromMap,
      ),
    );
  }
}
