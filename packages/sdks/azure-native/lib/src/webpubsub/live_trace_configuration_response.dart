// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'live_trace_category_response.dart';

/// Live trace configuration of a Microsoft.SignalRService resource.
class LiveTraceConfigurationResponse {
  /// Gets or sets the list of category configurations.
  final pulumi.Input<List<LiveTraceCategoryResponse>?>? categories;

  /// Indicates whether or not enable live trace.
  /// When it's set to true, live trace client can connect to the service.
  /// Otherwise, live trace client can't connect to the service, so that you are unable to receive any log, no matter what you configure in "categories".
  /// Available values: true, false.
  /// Case insensitive.
  final pulumi.Input<String?>? enabled;

  /// Creates a new [LiveTraceConfigurationResponse].
  /// [categories] Gets or sets the list of category configurations.
  /// [enabled] Indicates whether or not enable live trace.
  new({this.categories, pulumi.Input<String?>? enabled})
    : enabled = enabled ?? pulumi.Input.fromValue('false');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<LiveTraceCategoryResponse>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  LiveTraceCategoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) =>
            pulumi.decodeObjectList(value, LiveTraceCategoryResponse.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
    );
  }
}
