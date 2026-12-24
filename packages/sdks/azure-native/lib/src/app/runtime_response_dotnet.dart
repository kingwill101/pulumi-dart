// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// .NET app configuration
class const RuntimeResponseDotnet({
  /// Auto configure the ASP.NET Core Data Protection feature
  final pulumi.Input<bool?>? autoConfigureDataProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoConfigureDataProtection': ?autoConfigureDataProtection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoConfigureDataProtection: pulumi.decodeOptionalInput(
        map['autoConfigureDataProtection'],
        pulumi.decodeBool,
      ),
    );
  }
}
