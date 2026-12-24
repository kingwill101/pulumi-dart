// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_policy_or_template_response.dart';
import 'location_policy_response.dart';
import 'network_policy_response.dart';
import 'placement_policy_response.dart';
import 'service_account_response.dart';

/// A Job's resource allocation policy describes when, where, and how compute resources should be allocated for the Job.
class const AllocationPolicyResponse({
  /// Describe instances that can be created by this AllocationPolicy. Only instances[0] is supported now.
  required final pulumi.Input<List<InstancePolicyOrTemplateResponse>> instances,

  /// Labels applied to all VM instances and other resources created by AllocationPolicy. Labels could be user provided or system generated. You can assign up to 64 labels. [Google Compute Engine label restrictions](https://cloud.google.com/compute/docs/labeling-resources#restrictions) apply. Label names that start with "goog-" or "google-" are reserved.
  required final pulumi.Input<Map<String, String>> labels,

  /// Location where compute resources should be allocated for the Job.
  required final pulumi.Input<LocationPolicyResponse> location,

  /// The network policy. If you define an instance template in the InstancePolicyOrTemplate field, Batch will use the network settings in the instance template instead of this field.
  required final pulumi.Input<NetworkPolicyResponse> network,

  /// The placement policy.
  required final pulumi.Input<PlacementPolicyResponse> placement,

  /// Service account that VMs will run as.
  required final pulumi.Input<ServiceAccountResponse> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<InstancePolicyOrTemplateResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  InstancePolicyOrTemplateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': labels,
      'location':
          pulumi.Input.mapInputValue<
            LocationPolicyResponse,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'network':
          pulumi.Input.mapInputValue<
            NetworkPolicyResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'placement':
          pulumi.Input.mapInputValue<
            PlacementPolicyResponse,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'serviceAccount':
          pulumi.Input.mapInputValue<
            ServiceAccountResponse,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          InstancePolicyOrTemplateResponse.fromMap,
        ),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeObjectInput(
        map['location'],
        LocationPolicyResponse.fromMap,
      ),
      network: pulumi.decodeObjectInput(
        map['network'],
        NetworkPolicyResponse.fromMap,
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        PlacementPolicyResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeObjectInput(
        map['serviceAccount'],
        ServiceAccountResponse.fromMap,
      ),
    );
  }
}
