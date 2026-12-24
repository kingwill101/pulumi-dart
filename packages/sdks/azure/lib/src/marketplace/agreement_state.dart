// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Agreement resources.
class const AgreementState({
  final pulumi.Input<String?>? licenseTextLink,

  /// The Offer of the Marketplace Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? offer,

  /// The Plan of the Marketplace Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? plan,
  final pulumi.Input<String?>? privacyPolicyLink,

  /// The Publisher of the Marketplace Image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseTextLink': ?licenseTextLink,
      'offer': ?offer,
      'plan': ?plan,
      'privacyPolicyLink': ?privacyPolicyLink,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseTextLink: pulumi.decodeOptionalInput(
        map['licenseTextLink'],
        pulumi.decodeString,
      ),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      plan: pulumi.decodeOptionalInput(map['plan'], pulumi.decodeString),
      privacyPolicyLink: pulumi.decodeOptionalInput(
        map['privacyPolicyLink'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
