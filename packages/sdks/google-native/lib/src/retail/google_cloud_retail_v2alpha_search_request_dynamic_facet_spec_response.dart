// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specifications of dynamically generated facets.
class const GoogleCloudRetailV2alphaSearchRequestDynamicFacetSpecResponse({
  /// Mode of the DynamicFacet feature. Defaults to Mode.DISABLED if it's unset.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(mode: pulumi.decodeInput(map['mode'], pulumi.decodeString));
  }
}
