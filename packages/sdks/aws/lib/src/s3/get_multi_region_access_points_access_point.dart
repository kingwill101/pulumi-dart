// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_multi_region_access_points_access_point_public_access_block.dart';
import 'get_multi_region_access_points_access_point_region.dart';

class const GetMultiRegionAccessPointsAccessPoint({
  /// Alias for the multi-region access point.
  required final pulumi.Input<String> alias,

  /// Time the multi-region access point was created.
  required final pulumi.Input<String> createdAt,

  /// Name of the multi-region access point.
  required final pulumi.Input<String> name,

  /// Public access block configuration for this multi-region access point. See `publicAccessBlock` below.
  required final pulumi.Input<
    List<GetMultiRegionAccessPointsAccessPointPublicAccessBlock>
  >
  publicAccessBlocks,

  /// List of AWS Regions where the multi-region access point has data support. See `regions` below.
  required final pulumi.Input<List<GetMultiRegionAccessPointsAccessPointRegion>>
  regions,

  /// Current status of the multi-region access point.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'createdAt': createdAt,
      'name': name,
      'publicAccessBlocks':
          pulumi.Input.mapInputValue<
            List<GetMultiRegionAccessPointsAccessPointPublicAccessBlock>,
            List<Map<String, dynamic>>
          >(
            publicAccessBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  GetMultiRegionAccessPointsAccessPointPublicAccessBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regions':
          pulumi.Input.mapInputValue<
            List<GetMultiRegionAccessPointsAccessPointRegion>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<
                  GetMultiRegionAccessPointsAccessPointRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicAccessBlocks: pulumi.decodeInput(
        map['publicAccessBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMultiRegionAccessPointsAccessPointPublicAccessBlock.fromMap,
        ),
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMultiRegionAccessPointsAccessPointRegion.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
