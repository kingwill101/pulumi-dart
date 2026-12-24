// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';

/// Site properties.
class const SitePropertiesFormatResponse({
  /// List of NFVIs
  final pulumi.Input<List<dynamic>?>? nfvis,

  /// The provisioning state of the site resource. **TODO**: Confirm if this is needed.
  required final pulumi.Input<String> provisioningState,

  /// The list of site network services on the site.
  required final pulumi.Input<List<ReferencedResourceResponse>>
  siteNetworkServiceReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nfvis': ?nfvis,
      'provisioningState': provisioningState,
      'siteNetworkServiceReferences':
          pulumi.Input.mapInputValue<
            List<ReferencedResourceResponse>,
            List<Map<String, dynamic>>
          >(
            siteNetworkServiceReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfvis: pulumi.decodeOptionalInput(
        map['nfvis'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      siteNetworkServiceReferences: pulumi.decodeInput(
        map['siteNetworkServiceReferences'],
        (value) =>
            pulumi.decodeObjectList(value, ReferencedResourceResponse.fromMap),
      ),
    );
  }
}
