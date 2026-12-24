// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_instance_get_instance_args_doc}
/// Arguments for getInstance.
/// {@endtemplate}
/// {@macro pulumi_connect_get_instance_get_instance_args_doc}
class const GetInstanceArgs({
  /// Returns information on a specific connect instance by alias
  ///
  /// &gt; **NOTE:** One of either `instanceId` or `instanceAlias` is required.
  final pulumi.Input<String?>? instanceAlias,

  /// Returns information on a specific connect instance by ID
  final pulumi.Input<String?>? instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assigned to the instance.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceAlias': ?instanceAlias,
      'instanceId': ?instanceId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceAlias: pulumi.decodeOptionalInput(
        map['instanceAlias'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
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
