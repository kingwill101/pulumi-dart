// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationProvidersApplicationProviderDisplayData({
  /// Description of the application provider.
  required final pulumi.Input<String> description,

  /// Name of the application provider.
  required final pulumi.Input<String> displayName,

  /// URL that points to an icon that represents the application provider.
  required final pulumi.Input<String> iconUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'iconUrl': iconUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      iconUrl: pulumi.decodeInput(map['iconUrl'], pulumi.decodeString),
    );
  }
}
