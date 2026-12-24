// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustConfigTrustStoreIntermediateCa({
  /// PEM intermediate certificate used for building up paths for validation.
  /// Each certificate provided in PEM format may occupy up to 5kB.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? pemCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificate': ?pemCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificate: pulumi.decodeOptionalInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
