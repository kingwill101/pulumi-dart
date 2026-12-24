// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FhirStoreConsentConfigConsentHeaderHandling({
  /// Specifies the default server behavior when the header is empty. If not specified, the ScopeProfile.PERMIT_EMPTY_SCOPE option is used.
  /// Default value is `PERMIT_EMPTY_SCOPE`.
  /// Possible values are: `SCOPE_PROFILE_UNSPECIFIED`, `PERMIT_EMPTY_SCOPE`, `REQUIRED_ON_READ`.
  final pulumi.Input<String?>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profile': ?profile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
    );
  }
}
