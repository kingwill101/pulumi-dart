// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupTag({
  /// Key
  required final pulumi.Input<String> key,

  /// Enables propagation of the tag to
  /// Amazon EC2 instances launched via this ASG
  ///
  /// To declare multiple tags, additional `tag` blocks can be specified.
  ///
  /// &gt; **NOTE:** Other AWS APIs may automatically add special tags to their associated Auto Scaling group for management purposes, such as ECS Capacity Providers adding the `AmazonECSManaged` tag. These generally should be included in the configuration so Pulumi does not attempt to remove them and so if the `minSize` was greater than zero on creation, that these tag(s) are applied to any initial EC2 Instances in the Auto Scaling group. If these tag(s) were missing in the Auto Scaling group configuration on creation, affected EC2 Instances missing the tags may require manual intervention of adding the tags to ensure they work properly with the other AWS service.
  required final pulumi.Input<bool> propagateAtLaunch,

  /// Value
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'propagateAtLaunch': propagateAtLaunch,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      propagateAtLaunch: pulumi.decodeInput(
        map['propagateAtLaunch'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
