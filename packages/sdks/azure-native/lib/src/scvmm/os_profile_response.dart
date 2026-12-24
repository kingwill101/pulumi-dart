// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the resource properties.
class const OsProfileResponse({
  /// Gets or sets computer name.
  final pulumi.Input<String?>? computerName,

  /// Gets or sets os name.
  required final pulumi.Input<String> osName,

  /// Gets or sets the type of the os.
  required final pulumi.Input<String> osType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': ?computerName,
      'osName': osName,
      'osType': osType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
    );
  }
}
