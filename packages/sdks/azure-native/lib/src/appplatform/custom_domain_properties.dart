// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom domain of app resource payload.
class const CustomDomainProperties({
  /// The bound certificate name of domain.
  final pulumi.Input<String?>? certName,

  /// The thumbprint of bound certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certName': ?certName, 'thumbprint': ?thumbprint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certName: pulumi.decodeOptionalInput(
        map['certName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
