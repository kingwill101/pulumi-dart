// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication configuration information
class const DicomServiceAuthenticationConfigurationResponse({
  /// The audiences for the service
  required final pulumi.Input<List<String>> audiences,

  /// The authority url for the service
  required final pulumi.Input<String> authority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audiences': audiences, 'authority': authority};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authority: pulumi.decodeInput(map['authority'], pulumi.decodeString),
    );
  }
}
