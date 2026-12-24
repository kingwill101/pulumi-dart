// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Response options.
class const ResourceProviderManifestPropertiesResponseOptionsResponse({
  final pulumi.Input<String?>? serviceClientOptionsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceClientOptionsType': ?serviceClientOptionsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceClientOptionsType: pulumi.decodeOptionalInput(
        map['serviceClientOptionsType'],
        pulumi.decodeString,
      ),
    );
  }
}
