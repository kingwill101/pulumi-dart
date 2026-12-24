// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderManagedInstancesProviderInstanceLaunchTemplateLocalStorageConfiguration({
  /// Whether to use the local storage of the instance for Amazon ECS Managed Instances.
  final pulumi.Input<bool?>? useLocalStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useLocalStorage': ?useLocalStorage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useLocalStorage: pulumi.decodeOptionalInput(
        map['useLocalStorage'],
        pulumi.decodeBool,
      ),
    );
  }
}
