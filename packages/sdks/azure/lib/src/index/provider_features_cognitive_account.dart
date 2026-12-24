// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesCognitiveAccount({
  final pulumi.Input<bool?>? purgeSoftDeleteOnDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'purgeSoftDeleteOnDestroy': ?purgeSoftDeleteOnDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purgeSoftDeleteOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeleteOnDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}
