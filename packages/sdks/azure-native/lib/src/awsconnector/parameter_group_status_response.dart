// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ParameterGroupStatus
class const ParameterGroupStatusResponse({
  /// &lt;p&gt;The node IDs of one or more nodes to be rebooted.&lt;/p&gt;
  final pulumi.Input<List<String>?>? nodeIdsToReboot,

  /// &lt;p&gt;The status of parameter updates. &lt;/p&gt;
  final pulumi.Input<String?>? parameterApplyStatus,

  /// &lt;p&gt;The name of the parameter group.&lt;/p&gt;
  final pulumi.Input<String?>? parameterGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeIdsToReboot': ?nodeIdsToReboot,
      'parameterApplyStatus': ?parameterApplyStatus,
      'parameterGroupName': ?parameterGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeIdsToReboot: pulumi.decodeOptionalInput(
        map['nodeIdsToReboot'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameterApplyStatus: pulumi.decodeOptionalInput(
        map['parameterApplyStatus'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
