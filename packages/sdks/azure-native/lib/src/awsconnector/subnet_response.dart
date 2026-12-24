// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_zone_response.dart';

/// Definition of Subnet
class const SubnetResponse({
  /// &lt;p&gt;The Availability Zone of the subnet.&lt;/p&gt;
  final pulumi.Input<AvailabilityZoneResponse?>? subnetAvailabilityZone,

  /// &lt;p&gt;The subnet identifier.&lt;/p&gt;
  final pulumi.Input<String?>? subnetIdentifier,

  /// &lt;p&gt;The status of the subnet.&lt;/p&gt;
  final pulumi.Input<String?>? subnetStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subnetAvailabilityZone':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityZoneResponse,
            Map<String, dynamic>
          >(subnetAvailabilityZone, (value) => value.toMap()),
      'subnetIdentifier': ?subnetIdentifier,
      'subnetStatus': ?subnetStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetAvailabilityZone: pulumi.decodeOptionalObjectInput(
        map['subnetAvailabilityZone'],
        AvailabilityZoneResponse.fromMap,
      ),
      subnetIdentifier: pulumi.decodeOptionalInput(
        map['subnetIdentifier'],
        pulumi.decodeString,
      ),
      subnetStatus: pulumi.decodeOptionalInput(
        map['subnetStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
