// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scraper_source_eks.dart';
import 'scraper_source_vpc.dart';

class const ScraperSource({
  /// Configuration block for an EKS cluster source. See `eks` Block for details.
  final pulumi.Input<ScraperSourceEks?>? eks,

  /// Configuration block for a VPC source. See `vpc` Block for details.
  ///
  /// &gt; **NOTE:** Either `eks` or `vpc` must be specified, but not both.
  final pulumi.Input<ScraperSourceVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eks':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperSourceEks,
            Map<String, dynamic>
          >(eks, (value) => value.toMap()),
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperSourceVpc,
            Map<String, dynamic>
          >(vpc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eks: pulumi.decodeOptionalObjectInput(
        map['eks'],
        ScraperSourceEks.fromMap,
      ),
      vpc: pulumi.decodeOptionalObjectInput(
        map['vpc'],
        ScraperSourceVpc.fromMap,
      ),
    );
  }
}
