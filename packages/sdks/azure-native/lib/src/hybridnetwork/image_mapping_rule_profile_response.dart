// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image mapping rule profile
class const ImageMappingRuleProfileResponse({
  /// List of values.
  final pulumi.Input<String?>? userConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userConfiguration': ?userConfiguration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userConfiguration: pulumi.decodeOptionalInput(
        map['userConfiguration'],
        pulumi.decodeString,
      ),
    );
  }
}
