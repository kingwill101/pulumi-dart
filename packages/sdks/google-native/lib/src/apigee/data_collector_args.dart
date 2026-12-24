// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collector_type.dart';

/// {@template pulumi_apigee_v1_data_collector_args_doc}
/// The set of arguments for DataCollector.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_data_collector_args_doc}
class const DataCollectorArgs({
  /// ID of the data collector. Overrides any ID in the data collector resource. Must be a string beginning with `dc_` that contains only letters, numbers, and underscores.
  final pulumi.Input<String?>? dataCollectorId,

  /// A description of the data collector.
  final pulumi.Input<String?>? description,

  /// ID of the data collector. Must begin with `dc_`.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Immutable. The type of data this data collector will collect.
  final pulumi.Input<DataCollectorType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectorId': ?dataCollectorId,
      'description': ?description,
      'name': ?name,
      'organizationId': organizationId,
      'type': ?pulumi.Input.mapOptionalInputValue<DataCollectorType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectorId: pulumi.decodeOptionalInput(
        map['dataCollectorId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        DataCollectorType.fromValue,
      ),
    );
  }
}
