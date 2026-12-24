// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_access_point_details_public_access_block.dart';
import 'multi_region_access_point_details_region.dart';

class const MultiRegionAccessPointDetails({
  /// Name of the Multi-Region Access Point.
  required final pulumi.Input<String> name,

  /// Configuration block to manage the `PublicAccessBlock` configuration that you want to apply to this Multi-Region Access Point. You can enable the configuration options in any combination. See `publicAccessBlock` Block below.
  final pulumi.Input<MultiRegionAccessPointDetailsPublicAccessBlock?>?
  publicAccessBlock,

  /// Region configuration block to specify the bucket associated with the Multi-Region Access Point. See `region` Block below.
  required final pulumi.Input<List<MultiRegionAccessPointDetailsRegion>>
  regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'publicAccessBlock':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionAccessPointDetailsPublicAccessBlock,
            Map<String, dynamic>
          >(publicAccessBlock, (value) => value.toMap()),
      'regions':
          pulumi.Input.mapInputValue<
            List<MultiRegionAccessPointDetailsRegion>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<
                  MultiRegionAccessPointDetailsRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicAccessBlock: pulumi.decodeOptionalObjectInput(
        map['publicAccessBlock'],
        MultiRegionAccessPointDetailsPublicAccessBlock.fromMap,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeObjectList(
          value,
          MultiRegionAccessPointDetailsRegion.fromMap,
        ),
      ),
    );
  }
}
