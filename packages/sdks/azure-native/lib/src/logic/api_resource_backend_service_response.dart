// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The API backend service.
class const ApiResourceBackendServiceResponse({
  /// The service URL.
  final pulumi.Input<String?>? serviceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceUrl': ?serviceUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceUrl: pulumi.decodeOptionalInput(
        map['serviceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
