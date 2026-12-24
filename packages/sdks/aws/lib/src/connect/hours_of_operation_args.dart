// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hours_of_operation_config.dart';

/// {@template pulumi_connect_hours_of_operation_hours_of_operation_args_doc}
/// The set of arguments for HoursOfOperation.
/// {@endtemplate}
/// {@macro pulumi_connect_hours_of_operation_hours_of_operation_args_doc}
class const HoursOfOperationArgs({
  /// One or more config blocks which define the configuration information for the hours of operation: day, start time, and end time . Config blocks are documented below.
  required final pulumi.Input<List<HoursOfOperationConfig>> configs,

  /// Specifies the description of the Hours of Operation.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  required final pulumi.Input<String> instanceId,

  /// Specifies the name of the Hours of Operation.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the Hours of Operation. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the time zone of the Hours of Operation.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs':
          pulumi.Input.mapInputValue<
            List<HoursOfOperationConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  HoursOfOperationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeInput(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, HoursOfOperationConfig.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
