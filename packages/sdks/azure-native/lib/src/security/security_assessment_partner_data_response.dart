// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data regarding 3rd party partner integration
class const SecurityAssessmentPartnerDataResponse({
  /// Name of the company of the partner
  required final pulumi.Input<String> partnerName,

  /// secret to authenticate the partner - write only
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partnerName': partnerName, 'secret': secret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerName: pulumi.decodeInput(map['partnerName'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
