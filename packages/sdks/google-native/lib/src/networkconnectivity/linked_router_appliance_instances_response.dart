// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_appliance_instance_response.dart';

/// A collection of router appliance instances. If you configure multiple router appliance instances to receive data from the same set of sites outside of Google Cloud, we recommend that you associate those instances with the same spoke.
class const LinkedRouterApplianceInstancesResponse({
  /// The list of router appliance instances.
  required final pulumi.Input<List<RouterApplianceInstanceResponse>> instances,

  /// A value that controls whether site-to-site data transfer is enabled for these resources. Data transfer is available only in [supported locations](https://cloud.google.com/network-connectivity/docs/network-connectivity-center/concepts/locations).
  required final pulumi.Input<bool> siteToSiteDataTransfer,

  /// The VPC network where these router appliance instances are located.
  required final pulumi.Input<String> vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<RouterApplianceInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  RouterApplianceInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'siteToSiteDataTransfer': siteToSiteDataTransfer,
      'vpcNetwork': vpcNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterApplianceInstanceResponse.fromMap,
        ),
      ),
      siteToSiteDataTransfer: pulumi.decodeInput(
        map['siteToSiteDataTransfer'],
        pulumi.decodeBool,
      ),
      vpcNetwork: pulumi.decodeInput(map['vpcNetwork'], pulumi.decodeString),
    );
  }
}
