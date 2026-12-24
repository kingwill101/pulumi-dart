// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_state_change_reason_code_enum_value.dart';

/// Definition of ClusterStateChangeReason
class const ClusterStateChangeReason({
  /// &lt;p&gt;The programmatic code for the state change reason.&lt;/p&gt;
  final pulumi.Input<ClusterStateChangeReasonCodeEnumValue?>? code,

  /// &lt;p&gt;The descriptive message for the state change reason.&lt;/p&gt;
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStateChangeReasonCodeEnumValue,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        ClusterStateChangeReasonCodeEnumValue.fromMap,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
