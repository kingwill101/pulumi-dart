// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_managed_outbound_ipprofile_response.dart';
import 'resource_reference_response.dart';

/// Profile of the managed cluster NAT gateway.
class ManagedClusterNATGatewayProfileResponse {
  /// The effective outbound IP resources of the cluster NAT gateway.
  final pulumi.Input<List<ResourceReferenceResponse>> effectiveOutboundIPs;

  /// Desired outbound flow idle timeout in minutes. Allowed values are in the range of 4 to 120 (inclusive). The default value is 4 minutes.
  final pulumi.Input<int?>? idleTimeoutInMinutes;

  /// Profile of the managed outbound IP resources of the cluster NAT gateway.
  final pulumi.Input<ManagedClusterManagedOutboundIPProfileResponse?>?
  managedOutboundIPProfile;

  /// Creates a new [ManagedClusterNATGatewayProfileResponse].
  /// [effectiveOutboundIPs] The effective outbound IP resources of the cluster NAT gateway.
  /// [idleTimeoutInMinutes] Desired outbound flow idle timeout in minutes. Allowed values are in the range of 4 to 120 (inclusive). The default value is 4 minutes.
  /// [managedOutboundIPProfile] Profile of the managed outbound IP resources of the cluster NAT gateway.
  new({
    required this.effectiveOutboundIPs,
    pulumi.Input<int?>? idleTimeoutInMinutes,
    this.managedOutboundIPProfile,
  }) : idleTimeoutInMinutes = idleTimeoutInMinutes ?? pulumi.Input.fromValue(4);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveOutboundIPs':
          pulumi.Input.mapInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            effectiveOutboundIPs,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'managedOutboundIPProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterManagedOutboundIPProfileResponse,
            Map<String, dynamic>
          >(managedOutboundIPProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveOutboundIPs: pulumi.decodeInput(
        map['effectiveOutboundIPs'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      managedOutboundIPProfile: pulumi.decodeOptionalObjectInput(
        map['managedOutboundIPProfile'],
        ManagedClusterManagedOutboundIPProfileResponse.fromMap,
      ),
    );
  }
}
