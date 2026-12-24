// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_quick_connect_get_quick_connect_args_doc}
/// Arguments for getQuickConnect.
/// {@endtemplate}
/// {@macro pulumi_connect_get_quick_connect_get_quick_connect_args_doc}
class const GetQuickConnectArgs({
  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Quick Connect by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `quickConnectId` is required.
  final pulumi.Input<String?>? name,

  /// Returns information on a specific Quick Connect by Quick Connect ID
  final pulumi.Input<String?>? quickConnectId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the Quick Connect.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'name': ?name,
      'quickConnectId': ?quickConnectId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quickConnectId: pulumi.decodeOptionalInput(
        map['quickConnectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
