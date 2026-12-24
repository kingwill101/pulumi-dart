// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_spec_response.dart';

/// The properties of a failover group resource.
class const FailoverGroupPropertiesResponse({
  /// The resource ID of the partner SQL managed instance.
  required final pulumi.Input<String> partnerManagedInstanceId,

  /// The provisioning state of the failover group resource.
  required final pulumi.Input<String> provisioningState,

  /// The specifications of the failover group resource.
  required final pulumi.Input<FailoverGroupSpecResponse> spec,

  /// The status of the failover group custom resource.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerManagedInstanceId': partnerManagedInstanceId,
      'provisioningState': provisioningState,
      'spec':
          pulumi.Input.mapInputValue<
            FailoverGroupSpecResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerManagedInstanceId: pulumi.decodeInput(
        map['partnerManagedInstanceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        FailoverGroupSpecResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
