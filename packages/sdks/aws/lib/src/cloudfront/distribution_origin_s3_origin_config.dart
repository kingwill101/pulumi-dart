// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOriginS3OriginConfig({
  /// The CloudFront origin access identity to associate with the origin.
  required final pulumi.Input<String> originAccessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'originAccessIdentity': originAccessIdentity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originAccessIdentity: pulumi.decodeInput(
        map['originAccessIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
