// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inventory_destination.dart';
import 'inventory_filter.dart';
import 'inventory_schedule.dart';

/// {@template pulumi_s3_inventory_inventory_args_doc}
/// The set of arguments for Inventory.
/// {@endtemplate}
/// {@macro pulumi_s3_inventory_inventory_args_doc}
class const InventoryArgs({
  /// Name of the source bucket that inventory lists the objects for. Both general purpose and directory buckets are supported.
  required final pulumi.Input<String> bucket,

  /// Where to publish the inventory results. See `destination` Block below.
  required final pulumi.Input<InventoryDestination> destination,

  /// Whether to enable the inventory.
  final pulumi.Input<bool?>? enabled,

  /// Inventory filter. The inventory only includes objects that meet the filter's criteria. See `filter` Block below.
  final pulumi.Input<InventoryFilter?>? filter,

  /// Object versions to include in the inventory list. Valid values: `All`, `Current`.
  required final pulumi.Input<String> includedObjectVersions,

  /// Unique identifier of the inventory configuration for the bucket.
  final pulumi.Input<String?>? name,

  /// List of optional fields that are included in the inventory results. Please refer to the S3 [documentation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_InventoryConfiguration.html#AmazonS3-Type-InventoryConfiguration-OptionalFields) for more details.
  final pulumi.Input<List<String>?>? optionalFields,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schedule for generating inventory results. See `schedule` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<InventorySchedule> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'destination':
          pulumi.Input.mapInputValue<
            InventoryDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': ?enabled,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            InventoryFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includedObjectVersions': includedObjectVersions,
      'name': ?name,
      'optionalFields': ?optionalFields,
      'region': ?region,
      'schedule':
          pulumi.Input.mapInputValue<InventorySchedule, Map<String, dynamic>>(
            schedule,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        InventoryDestination.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        InventoryFilter.fromMap,
      ),
      includedObjectVersions: pulumi.decodeInput(
        map['includedObjectVersions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optionalFields: pulumi.decodeOptionalInput(
        map['optionalFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        InventorySchedule.fromMap,
      ),
    );
  }
}
