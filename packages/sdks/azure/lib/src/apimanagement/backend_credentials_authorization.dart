// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendCredentialsAuthorization({
  /// The authentication Parameter value.
  final pulumi.Input<String?>? parameter,

  /// The authentication Scheme name.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameter': ?parameter, 'scheme': ?scheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameter: pulumi.decodeOptionalInput(
        map['parameter'],
        pulumi.decodeString,
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
