// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DestinationOptionsModelProperties
class const DestinationOptionsModelPropertiesResponse({
  /// Property fileFormat
  final pulumi.Input<String?>? fileFormat,

  /// Property hiveCompatiblePartitions
  final pulumi.Input<bool?>? hiveCompatiblePartitions,

  /// Property perHourPartition
  final pulumi.Input<bool?>? perHourPartition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileFormat': ?fileFormat,
      'hiveCompatiblePartitions': ?hiveCompatiblePartitions,
      'perHourPartition': ?perHourPartition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        pulumi.decodeString,
      ),
      hiveCompatiblePartitions: pulumi.decodeOptionalInput(
        map['hiveCompatiblePartitions'],
        pulumi.decodeBool,
      ),
      perHourPartition: pulumi.decodeOptionalInput(
        map['perHourPartition'],
        pulumi.decodeBool,
      ),
    );
  }
}
