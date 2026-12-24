// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_anchor_source_source_data.dart';

class const TrustAnchorSource({
  /// The data denoting the source of trust, documented below
  required final pulumi.Input<TrustAnchorSourceSourceData> sourceData,

  /// The type of the source of trust. Must be either `AWS_ACM_PCA` or `CERTIFICATE_BUNDLE`.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceData':
          pulumi.Input.mapInputValue<
            TrustAnchorSourceSourceData,
            Map<String, dynamic>
          >(sourceData, (value) => value.toMap()),
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceData: pulumi.decodeObjectInput(
        map['sourceData'],
        TrustAnchorSourceSourceData.fromMap,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
