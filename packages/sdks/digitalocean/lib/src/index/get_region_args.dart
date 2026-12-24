// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_region_get_region_args_doc}
/// Arguments for getRegion.
/// {@endtemplate}
/// {@macro pulumi_index_get_region_get_region_args_doc}
class const GetRegionArgs({
  /// A human-readable string that is used as a unique identifier for each region.
  required final pulumi.Input<String> slug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'slug': slug};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(slug: pulumi.decodeInput(map['slug'], pulumi.decodeString));
  }
}
