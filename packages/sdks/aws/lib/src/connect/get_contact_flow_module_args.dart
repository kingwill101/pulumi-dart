// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_contact_flow_module_get_contact_flow_module_args_doc}
/// Arguments for getContactFlowModule.
/// {@endtemplate}
/// {@macro pulumi_connect_get_contact_flow_module_get_contact_flow_module_args_doc}
class const GetContactFlowModuleArgs({
  /// Returns information on a specific Contact Flow Module by contact flow module ID
  final pulumi.Input<String?>? contactFlowModuleId,

  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Contact Flow Module by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `contactFlowModuleId` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the Contact Flow Module.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactFlowModuleId': ?contactFlowModuleId,
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowModuleId: pulumi.decodeOptionalInput(
        map['contactFlowModuleId'],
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
