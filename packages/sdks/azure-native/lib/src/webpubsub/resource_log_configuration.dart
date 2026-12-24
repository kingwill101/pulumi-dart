// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_log_category.dart';

/// Resource log configuration of a Microsoft.SignalRService resource.
class const ResourceLogConfiguration({
  /// Gets or sets the list of category configurations.
  final pulumi.Input<List<ResourceLogCategory>?>? categories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceLogCategory>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceLogCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(value, ResourceLogCategory.fromMap),
      ),
    );
  }
}
