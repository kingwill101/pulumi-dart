// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesMachineLearning({
  final pulumi.Input<bool?>? purgeSoftDeletedWorkspaceOnDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'purgeSoftDeletedWorkspaceOnDestroy': ?purgeSoftDeletedWorkspaceOnDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      purgeSoftDeletedWorkspaceOnDestroy: pulumi.decodeOptionalInput(
        map['purgeSoftDeletedWorkspaceOnDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}
