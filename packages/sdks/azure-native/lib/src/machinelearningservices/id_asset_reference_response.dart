// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an asset via its ARM resource ID.
class const IdAssetReferenceResponse({
  /// [Required] ARM resource ID of the asset.
  required final pulumi.Input<String> assetId,

  /// Enum to determine which reference method to use for an asset.
  /// Expected value is 'Id'.
  required final pulumi.Input<String> referenceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetId': assetId,
      'referenceType': referenceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetId: pulumi.decodeInput(map['assetId'], pulumi.decodeString),
      referenceType: pulumi.decodeInput(
        map['referenceType'],
        pulumi.decodeString,
      ),
    );
  }
}
