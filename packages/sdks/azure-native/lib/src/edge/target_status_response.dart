// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_status_response.dart';

/// Target Status
class const TargetStatusResponse({
  /// Component statuses
  final pulumi.Input<List<ComponentStatusResponse>?>? componentStatuses,

  /// Target name
  final pulumi.Input<String?>? name,

  /// Target status
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComponentStatusResponse>,
            List<Map<String, dynamic>>
          >(
            componentStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ComponentStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentStatuses: pulumi.decodeOptionalInput(
        map['componentStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, ComponentStatusResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
