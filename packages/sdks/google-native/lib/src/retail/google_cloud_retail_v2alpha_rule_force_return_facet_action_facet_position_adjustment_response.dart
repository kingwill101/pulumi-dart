// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Each facet position adjustment consists of a single attribute name (i.e. facet key) along with a specified position.
class const GoogleCloudRetailV2alphaRuleForceReturnFacetActionFacetPositionAdjustmentResponse({
  /// The attribute name to force return as a facet. Each attribute name should be a valid attribute name, be non-empty and contain at most 80 characters long.
  required final pulumi.Input<String> attributeName,

  /// This is the position in the request as explained above. It should be strictly positive be at most 100.
  required final pulumi.Input<int> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'position': position,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
    );
  }
}
