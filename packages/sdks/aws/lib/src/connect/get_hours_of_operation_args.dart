// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_hours_of_operation_get_hours_of_operation_args_doc}
/// Arguments for getHoursOfOperation.
/// {@endtemplate}
/// {@macro pulumi_connect_get_hours_of_operation_get_hours_of_operation_args_doc}
class const GetHoursOfOperationArgs({
  /// Returns information on a specific Hours of Operation by hours of operation ID
  final pulumi.Input<String?>? hoursOfOperationId,

  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Hours of Operation by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `hoursOfOperationId` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the Hours of Operation.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hoursOfOperationId': ?hoursOfOperationId,
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hoursOfOperationId: pulumi.decodeOptionalInput(
        map['hoursOfOperationId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
