// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesResourceGroup({
  final pulumi.Input<bool?>? preventDeletionIfContainsResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preventDeletionIfContainsResources': ?preventDeletionIfContainsResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preventDeletionIfContainsResources: pulumi.decodeOptionalInput(
        map['preventDeletionIfContainsResources'],
        pulumi.decodeBool,
      ),
    );
  }
}
