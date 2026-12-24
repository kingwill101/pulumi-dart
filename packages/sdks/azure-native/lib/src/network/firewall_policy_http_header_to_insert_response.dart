// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// name and value of HTTP/S header to insert
class const FirewallPolicyHttpHeaderToInsertResponse({
  /// Contains the name of the header
  final pulumi.Input<String?>? headerName,

  /// Contains the value of the header
  final pulumi.Input<String?>? headerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': ?headerName,
      'headerValue': ?headerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeOptionalInput(
        map['headerName'],
        pulumi.decodeString,
      ),
      headerValue: pulumi.decodeOptionalInput(
        map['headerValue'],
        pulumi.decodeString,
      ),
    );
  }
}
