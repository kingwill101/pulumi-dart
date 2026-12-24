// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An existing VPC network.
class const LinkedVpcNetworkResponse({
  /// Optional. IP ranges encompassing the subnets to be excluded from peering.
  required final pulumi.Input<List<String>> excludeExportRanges,

  /// The URI of the VPC network resource.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExportRanges': excludeExportRanges,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeExportRanges: pulumi.decodeInput(
        map['excludeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
