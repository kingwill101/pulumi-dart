// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountTokenFilter({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// When true, includes recently-expired tokens in the response.
  required final pulumi.Input<bool> includeExpired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'includeExpired': includeExpired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      includeExpired: pulumi.decodeInput(
        map['includeExpired'],
        pulumi.decodeBool,
      ),
    );
  }
}
