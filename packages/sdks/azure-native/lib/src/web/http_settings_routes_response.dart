// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the paths HTTP requests.
class const HttpSettingsRoutesResponse({
  /// The prefix that should precede all the authentication/authorization paths.
  final pulumi.Input<String?>? apiPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiPrefix': ?apiPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiPrefix: pulumi.decodeOptionalInput(
        map['apiPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
