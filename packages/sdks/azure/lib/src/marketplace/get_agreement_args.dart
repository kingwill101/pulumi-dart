// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_get_agreement_get_agreement_args_doc}
/// Arguments for getAgreement.
/// {@endtemplate}
/// {@macro pulumi_marketplace_get_agreement_get_agreement_args_doc}
class const GetAgreementArgs({
  /// The Offer of the Marketplace Image.
  required final pulumi.Input<String> offer,

  /// The Plan of the Marketplace Image.
  required final pulumi.Input<String> plan,

  /// The Publisher of the Marketplace Image.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offer': offer,
      'plan': plan,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      plan: pulumi.decodeInput(map['plan'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
