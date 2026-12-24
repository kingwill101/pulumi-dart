// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_address_properties_response.dart';

/// Site properties
class const SitePropertiesSitesByServiceGroupResponse({
  /// Description of Site resource
  final pulumi.Input<String?>? description,

  /// displayName of Site resource
  final pulumi.Input<String?>? displayName,

  /// Key-value pairs for labeling the site resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Provisioning state of last operation
  required final pulumi.Input<String> provisioningState,

  /// Physical address of the site
  final pulumi.Input<SiteAddressPropertiesResponse?>? siteAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'provisioningState': provisioningState,
      'siteAddress':
          ?pulumi.Input.mapOptionalInputValue<
            SiteAddressPropertiesResponse,
            Map<String, dynamic>
          >(siteAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      siteAddress: pulumi.decodeOptionalObjectInput(
        map['siteAddress'],
        SiteAddressPropertiesResponse.fromMap,
      ),
    );
  }
}
