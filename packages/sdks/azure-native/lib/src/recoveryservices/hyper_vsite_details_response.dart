// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vhost_details_response.dart';

/// HyperVSite fabric specific details.
class const HyperVSiteDetailsResponse({
  /// The list of Hyper-V hosts associated with the fabric.
  final pulumi.Input<List<HyperVHostDetailsResponse>?>? hyperVHosts,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'HyperVSite'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperVHosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperVHostDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            hyperVHosts,
            (value) =>
                pulumi.Input.encodeList<
                  HyperVHostDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperVHosts: pulumi.decodeOptionalInput(
        map['hyperVHosts'],
        (value) =>
            pulumi.decodeObjectList(value, HyperVHostDetailsResponse.fromMap),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
