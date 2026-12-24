// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceAggregatedAssociationOverview
class const InstanceAggregatedAssociationOverviewResponse({
  /// &lt;p&gt;Detailed status information about the aggregated associations.&lt;/p&gt;
  final pulumi.Input<String?>? detailedStatus,

  /// &lt;p&gt;The number of associations for the managed nodes.&lt;/p&gt;
  final pulumi.Input<Map<String, int>?>?
  instanceAssociationStatusAggregatedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailedStatus': ?detailedStatus,
      'instanceAssociationStatusAggregatedCount':
          ?instanceAssociationStatusAggregatedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailedStatus: pulumi.decodeOptionalInput(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      instanceAssociationStatusAggregatedCount: pulumi.decodeOptionalInput(
        map['instanceAssociationStatusAggregatedCount'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
    );
  }
}
