// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesAppConfiguration({
  final pulumi.Input<bool?>? purgeSoftDeleteOnDestroy,
  final pulumi.Input<bool?>? recoverSoftDeleted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'purgeSoftDeleteOnDestroy': ?purgeSoftDeleteOnDestroy,
      'recoverSoftDeleted': ?recoverSoftDeleted,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purgeSoftDeleteOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeleteOnDestroy'],
        pulumi.decodeBool,
      ),
      recoverSoftDeleted: pulumi.decodeOptionalInput(
        map['recoverSoftDeleted'],
        pulumi.decodeBool,
      ),
    );
  }
}
