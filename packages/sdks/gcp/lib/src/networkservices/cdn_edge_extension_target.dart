// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CdnEdgeExtensionTarget({
  /// A list of references to the resources that are targeted by CdnEdgeExtension.
  /// Types of resources supported: EdgeCacheService.
  /// The format can be `projects/{project}/locations/{location}/edgeCacheServices/{edgeCacheService}` or
  /// `//networkservices.googleapis.com/projects/{project}/locations/{location}/edgeCacheServices/{edgeCacheService}`.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resources': resources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
