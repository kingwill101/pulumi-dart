// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

/// The instance view of a virtual machine extension.
class const VirtualMachineExtensionInstanceViewResponse({
  /// The virtual machine extension name.
  final pulumi.Input<String?>? name,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? substatuses,

  /// Specifies the type of the extension; an example is "CustomScriptExtension".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'substatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            substatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      substatuses: pulumi.decodeOptionalInput(
        map['substatuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
