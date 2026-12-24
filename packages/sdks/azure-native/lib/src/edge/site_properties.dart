// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_address_properties.dart';

/// Site properties
class const SiteProperties({
  /// AddressResource ArmId of Site resource
  final pulumi.Input<String?>? addressResourceId,

  /// Description of Site resource
  final pulumi.Input<String?>? description,

  /// displayName of Site resource
  final pulumi.Input<String?>? displayName,

  /// Key-value pairs for labeling the site resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Physical address of the site
  final pulumi.Input<SiteAddressProperties?>? siteAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressResourceId': ?addressResourceId,
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'siteAddress':
          ?pulumi.Input.mapOptionalInputValue<
            SiteAddressProperties,
            Map<String, dynamic>
          >(siteAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressResourceId: pulumi.decodeOptionalInput(
        map['addressResourceId'],
        pulumi.decodeString,
      ),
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
      siteAddress: pulumi.decodeOptionalObjectInput(
        map['siteAddress'],
        SiteAddressProperties.fromMap,
      ),
    );
  }
}
