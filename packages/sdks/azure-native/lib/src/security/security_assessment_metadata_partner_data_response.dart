// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the partner that created the assessment
class const SecurityAssessmentMetadataPartnerDataResponse({
  /// Name of the company of the partner
  required final pulumi.Input<String> partnerName,

  /// Name of the product of the partner that created the assessment
  final pulumi.Input<String?>? productName,

  /// Secret to authenticate the partner and verify it created the assessment - write only
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerName': partnerName,
      'productName': ?productName,
      'secret': secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerName: pulumi.decodeInput(map['partnerName'], pulumi.decodeString),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
