// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hours_of_operation_config.dart';

/// Result data returned by getHoursOfOperation.
class const GetHoursOfOperationResult({
  /// ARN of the Hours of Operation.
  final String? arn,

  /// Configuration information for the hours of operation: day, start time, and end time . Config blocks are documented below. Config blocks are documented below.
  final List<GetHoursOfOperationConfig>? configs,

  /// Description of the Hours of Operation.
  final String? description,

  /// The identifier for the hours of operation.
  final String? hoursOfOperationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Identifier of the hosting Amazon Connect Instance.
  final String? instanceId,

  /// Name of the Hours of Operation.
  final String? name,
  final String? region,

  /// Map of tags to assign to the Hours of Operation.
  final Map<String, String>? tags,

  /// Time zone of the Hours of Operation.
  final String? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHoursOfOperationConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'hoursOfOperationId': ?hoursOfOperationId,
      'id': ?id,
      'instanceId': ?instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, GetHoursOfOperationConfig.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      hoursOfOperationId: pulumi.decodeOptional(
        map['hoursOfOperationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
    );
  }
}
