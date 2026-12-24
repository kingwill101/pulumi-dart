// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateRenewalSummary({
  /// The status of ACM's managed renewal of the certificate
  final pulumi.Input<String?>? renewalStatus,

  /// The reason that a renewal request was unsuccessful or is pending
  final pulumi.Input<String?>? renewalStatusReason,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'renewalStatus': ?renewalStatus,
      'renewalStatusReason': ?renewalStatusReason,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      renewalStatus: pulumi.decodeOptionalInput(
        map['renewalStatus'],
        pulumi.decodeString,
      ),
      renewalStatusReason: pulumi.decodeOptionalInput(
        map['renewalStatusReason'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
