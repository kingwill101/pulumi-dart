// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_role_type_enum_value.dart';
import 'placement_group_strategy_enum_value.dart';

/// Definition of PlacementGroupConfig
class const PlacementGroupConfig({
  /// &lt;p&gt;Role of the instance in the cluster.&lt;/p&gt; &lt;p&gt;Starting with Amazon EMR release 5.23.0, the only supported instance role is &lt;code&gt;MASTER&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<InstanceRoleTypeEnumValue?>? instanceRole,

  /// &lt;p&gt;Amazon EC2 Placement Group strategy associated with instance role.&lt;/p&gt; &lt;p&gt;Starting with Amazon EMR release 5.23.0, the only supported placement strategy is &lt;code&gt;SPREAD&lt;/code&gt; for the &lt;code&gt;MASTER&lt;/code&gt; instance role.&lt;/p&gt;
  final pulumi.Input<PlacementGroupStrategyEnumValue?>? placementStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceRole':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceRoleTypeEnumValue,
            Map<String, dynamic>
          >(instanceRole, (value) => value.toMap()),
      'placementStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementGroupStrategyEnumValue,
            Map<String, dynamic>
          >(placementStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceRole: pulumi.decodeOptionalObjectInput(
        map['instanceRole'],
        InstanceRoleTypeEnumValue.fromMap,
      ),
      placementStrategy: pulumi.decodeOptionalObjectInput(
        map['placementStrategy'],
        PlacementGroupStrategyEnumValue.fromMap,
      ),
    );
  }
}
