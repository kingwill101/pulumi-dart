// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The standby pool profile reference.
class const StandbyPoolProfileDefinitionResponse({
  /// The flag to determine whether ACI should fail the create request if the container group can not be obtained from standby pool.
  final pulumi.Input<bool?>? failContainerGroupCreateOnReuseFailure,

  /// The standby pool profile reference id.This will be an ARM resource id in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.StandbyPool/standbyContainerGroupPools/{standbyPoolName}'.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failContainerGroupCreateOnReuseFailure':
          ?failContainerGroupCreateOnReuseFailure,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failContainerGroupCreateOnReuseFailure: pulumi.decodeOptionalInput(
        map['failContainerGroupCreateOnReuseFailure'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
