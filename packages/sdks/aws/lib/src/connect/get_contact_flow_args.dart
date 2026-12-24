// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_contact_flow_get_contact_flow_args_doc}
/// Arguments for getContactFlow.
/// {@endtemplate}
/// {@macro pulumi_connect_get_contact_flow_get_contact_flow_args_doc}
class const GetContactFlowArgs({
  /// Returns information on a specific Contact Flow by contact flow ID
  final pulumi.Input<String?>? contactFlowId,

  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Contact Flow by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `contactFlowId` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to assign to the Contact Flow.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of Contact Flow.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactFlowId': ?contactFlowId,
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowId: pulumi.decodeOptionalInput(
        map['contactFlowId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
