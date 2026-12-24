// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trail_event_selector_data_resource.dart';

class const TrailEventSelector({
  /// Configuration block for data events. See details below.
  final pulumi.Input<List<TrailEventSelectorDataResource>?>? dataResources,

  /// A set of event sources to exclude. Valid values include: `kms.amazonaws.com` and `rdsdata.amazonaws.com`. `includeManagementEvents` must be set to`true` to allow this.
  final pulumi.Input<List<String>?>? excludeManagementEventSources,

  /// Whether to include management events for your trail. Defaults to `true`.
  final pulumi.Input<bool?>? includeManagementEvents,

  /// Type of events to log. Valid values are `ReadOnly`, `WriteOnly`, `All`. Default value is `All`.
  final pulumi.Input<String?>? readWriteType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrailEventSelectorDataResource>,
            List<Map<String, dynamic>>
          >(
            dataResources,
            (value) =>
                pulumi.Input.encodeList<
                  TrailEventSelectorDataResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeManagementEventSources': ?excludeManagementEventSources,
      'includeManagementEvents': ?includeManagementEvents,
      'readWriteType': ?readWriteType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataResources: pulumi.decodeOptionalInput(
        map['dataResources'],
        (value) => pulumi.decodeObjectList(
          value,
          TrailEventSelectorDataResource.fromMap,
        ),
      ),
      excludeManagementEventSources: pulumi.decodeOptionalInput(
        map['excludeManagementEventSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeManagementEvents: pulumi.decodeOptionalInput(
        map['includeManagementEvents'],
        pulumi.decodeBool,
      ),
      readWriteType: pulumi.decodeOptionalInput(
        map['readWriteType'],
        pulumi.decodeString,
      ),
    );
  }
}
