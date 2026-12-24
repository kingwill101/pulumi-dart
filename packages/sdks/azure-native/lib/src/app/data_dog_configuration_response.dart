// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of datadog
class const DataDogConfigurationResponse({
  /// The data dog api key
  final pulumi.Input<String?>? key,

  /// The data dog site
  final pulumi.Input<String?>? site,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'site': ?site};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      site: pulumi.decodeOptionalInput(map['site'], pulumi.decodeString),
    );
  }
}
