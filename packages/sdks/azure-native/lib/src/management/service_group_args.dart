// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_group_properties.dart';

/// {@template pulumi_management_service_group_args_doc}
/// The set of arguments for ServiceGroup.
/// {@endtemplate}
/// {@macro pulumi_management_service_group_args_doc}
class const ServiceGroupArgs({
  /// The kind of the serviceGroup.
  final pulumi.Input<String?>? kind,

  /// ServiceGroup creation request body parameters.
  final pulumi.Input<ServiceGroupProperties?>? properties,

  /// ServiceGroup Name.
  final pulumi.Input<String?>? serviceGroupName,

  /// The serviceGroup tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'serviceGroupName': ?serviceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ServiceGroupProperties.fromMap,
      ),
      serviceGroupName: pulumi.decodeOptionalInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
