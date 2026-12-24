// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_agreement_agreement_args_doc}
/// The set of arguments for Agreement.
/// {@endtemplate}
/// {@macro pulumi_marketplace_agreement_agreement_args_doc}
class const AgreementArgs({
  /// The Offer of the Marketplace Image. Changing this forces a new resource to be created.
  required final pulumi.Input<String> offer,

  /// The Plan of the Marketplace Image. Changing this forces a new resource to be created.
  required final pulumi.Input<String> plan,

  /// The Publisher of the Marketplace Image. Changing this forces a new resource to be created.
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
