// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeLinkedVpcNetwork({
  /// IP ranges encompassing the subnets to be excluded from peering.
  final pulumi.Input<List<String>?>? excludeExportRanges,

  /// IP ranges allowed to be included from peering.
  final pulumi.Input<List<String>?>? includeExportRanges,

  /// The URI of the VPC network resource.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExportRanges': ?excludeExportRanges,
      'includeExportRanges': ?includeExportRanges,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeExportRanges: pulumi.decodeOptionalInput(
        map['excludeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeExportRanges: pulumi.decodeOptionalInput(
        map['includeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
