// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'boundary_resource_filter_tag_filter.dart';

class const BoundaryResourceFilter({
  /// A tag based filter. A project must match it to be included in the
  /// Boundary.
  /// Structure is documented below.
  required final pulumi.Input<BoundaryResourceFilterTagFilter> tagFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tagFilter':
          pulumi.Input.mapInputValue<
            BoundaryResourceFilterTagFilter,
            Map<String, dynamic>
          >(tagFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagFilter: pulumi.decodeObjectInput(
        map['tagFilter'],
        BoundaryResourceFilterTagFilter.fromMap,
      ),
    );
  }
}
