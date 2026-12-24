// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_log_category_response.dart';

/// Resource log configuration of a Microsoft.SignalRService resource.
class const ResourceLogConfigurationResponse({
  /// Gets or sets the list of category configurations.
  final pulumi.Input<List<ResourceLogCategoryResponse>?>? categories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceLogCategoryResponse>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceLogCategoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceLogCategoryResponse.fromMap),
      ),
    );
  }
}
