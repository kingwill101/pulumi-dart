// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_dataview_segment_configuration.dart';

/// Input properties used for looking up and filtering KxDataview resources.
class const KxDataviewState({
  /// ARN identifier of the KX dataview.
  final pulumi.Input<String?>? arn,

  /// Whether to apply all the future additions and corrections automatically to the dataview when you ingest new changesets. Defaults to `false`.
  final pulumi.Input<bool?>? autoUpdate,

  /// Identifier of the availability zones. If attaching a volume, the volume must be in the same availability zone as the dataview that you are attaching to.
  final pulumi.Input<String?>? availabilityZoneId,

  /// Number of availability zones you want to assign per cluster. Valid values are `SINGLE` (assigns one availability zone per cluster) and `MULTI` (assigns all the availability zones per cluster).
  final pulumi.Input<String?>? azMode,

  /// Unique identifier of the changeset of the database that you want to use to ingest data.
  final pulumi.Input<String?>? changesetId,

  /// Timestamp at which the dataview was created in FinSpace. Value determined as epoch time in milliseconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final pulumi.Input<String?>? createdTimestamp,

  /// Name of the database where you want to create a dataview.
  final pulumi.Input<String?>? databaseName,

  /// Description for the dataview.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the KX environment.
  final pulumi.Input<String?>? environmentId,

  /// Last time that the dataview was updated in FinSpace. The value is determined as epoch time in milliseconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final pulumi.Input<String?>? lastModifiedTimestamp,

  /// Unique identifier for the dataview.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Whether to make the dataview writable to perform database maintenance. You cannot create partial writable dataviews; you must provide the entire database path and cannot perform updates, so `autoUpdate` must be `false` when `readWrite` is `true`. You must also use a unique volume, and once a dataview is writable you cannot change it to read-only.
  final pulumi.Input<bool?>? readWrite,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration that contains the database path of the data that you want to place on each selected volume. Each segment must have a unique database path for each volume. If you do not explicitly specify any database path for a volume, they are accessible from the cluster through the default S3/object store segment. See `segmentConfigurations` below.
  final pulumi.Input<List<KxDataviewSegmentConfiguration>?>?
  segmentConfigurations,

  /// Status of the dataview.
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoUpdate': ?autoUpdate,
      'availabilityZoneId': ?availabilityZoneId,
      'azMode': ?azMode,
      'changesetId': ?changesetId,
      'createdTimestamp': ?createdTimestamp,
      'databaseName': ?databaseName,
      'description': ?description,
      'environmentId': ?environmentId,
      'lastModifiedTimestamp': ?lastModifiedTimestamp,
      'name': ?name,
      'readWrite': ?readWrite,
      'region': ?region,
      'segmentConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxDataviewSegmentConfiguration>,
            List<Map<String, dynamic>>
          >(
            segmentConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxDataviewSegmentConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoUpdate: pulumi.decodeOptionalInput(
        map['autoUpdate'],
        pulumi.decodeBool,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      azMode: pulumi.decodeOptionalInput(map['azMode'], pulumi.decodeString),
      changesetId: pulumi.decodeOptionalInput(
        map['changesetId'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      lastModifiedTimestamp: pulumi.decodeOptionalInput(
        map['lastModifiedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      readWrite: pulumi.decodeOptionalInput(
        map['readWrite'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      segmentConfigurations: pulumi.decodeOptionalInput(
        map['segmentConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxDataviewSegmentConfiguration.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
